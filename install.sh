#!/usr/bin/env bash
# Instalador de HCR N3N3 + comando n3hcr
set -Eeuo pipefail

[[ $EUID -eq 0 ]] || { echo "Ejecutá como root." >&2; exit 1; }

REPO_RAW="https://raw.githubusercontent.com/zuri360/HCR-N3N3/main"
REPO_TARBALL="https://github.com/zuri360/HCR-N3N3/archive/refs/heads/main.tar.gz"
DEST="${N3HCR_DIR:-/opt/n3n3-hcr}"
BIN_DIR="/usr/local/bin"

script_dir="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

if [[ -f "$script_dir/Modulos/n3n3_bhttp_custom" && -f "$script_dir/n3hcr" ]]; then
  src="$tmp/HCR-N3N3-main"
  mkdir -p "$src"
  tar -C "$script_dir" --exclude=.git -cf - . | tar -C "$src" -xf -
else
  echo "[n3hcr] Descargando HCR-N3N3 desde GitHub..."
  curl -fsSL --connect-timeout 10 --max-time 180 "$REPO_TARBALL" -o "$tmp/repo.tar.gz"
  tar -xzf "$tmp/repo.tar.gz" -C "$tmp"
  src="$tmp/HCR-N3N3-main"
fi

[[ -f "$src/Modulos/n3n3_bhttp_custom" && -f "$src/n3hcr" ]] || { echo "No se pudo preparar el paquete." >&2; exit 1; }

rm -rf "$DEST"
mkdir -p "$DEST"
tar -C "$src" -cf - . | tar -C "$DEST" -xf -

chmod +x "$DEST/n3hcr" "$DEST/Modulos/n3n3_bhttp_custom" \
  "$DEST/IA_N3N3/claro/bin/n3n3-hcr-server-linux-amd64"

install -d -m 0755 "$BIN_DIR"
ln -sfn "$DEST/n3hcr" "$BIN_DIR/n3hcr"
chmod +x "$BIN_DIR/n3hcr" 2>/dev/null || true

echo "[n3hcr] Instalado en: $DEST"
echo "[n3hcr] Comando: n3hcr"
echo "[n3hcr] Repo: https://github.com/zuri360/HCR-N3N3"
echo "[n3hcr] Raw: $REPO_RAW"
