# HCR-N3N3

Repositorio standalone con el **motor HCR de N3N3**, su menú BHTTP Custom y la documentación de perfiles HCR.

## Contenido

- `n3hcr`: comando que abre el menú HCR / BHTTP Custom.
- `install.sh`: instala el repo en `/opt/n3n3-hcr` y crea `/usr/local/bin/n3hcr`.
- `Modulos/n3n3_bhttp_custom`: script completo del menú BHTTP Custom / HTTP Custom (979 líneas).
- `IA_N3N3/claro/bin/n3n3-hcr-server-linux-amd64`: binario HCR real (ELF estático amd64).
- `IA_N3N3/claro/bin/n3n3-hcr-server-linux-amd64.sha256`: SHA-256 del binario.
- `docs/`: documentación de HCR v6.94–v6.99 y pruebas.

## Requisitos

- Ubuntu/Debian con systemd, como `root`.
- Arquitectura `amd64`.
- `bash`, `systemctl`, `ss`, `sha256sum`, `openssl`.

## Instalación y comando

```bash
curl -fsSL https://raw.githubusercontent.com/zuri360/HCR-N3N3/main/install.sh | bash
```

Luego:

```bash
n3hcr
```

El instalador descarga desde:

```text
https://github.com/zuri360/HCR-N3N3
https://raw.githubusercontent.com/zuri360/HCR-N3N3/main
```

y lo instala en `/opt/n3n3-hcr` creando el symlink `/usr/local/bin/n3hcr`.

## Uso manual

```bash
git clone https://github.com/zuri360/HCR-N3N3.git
cd HCR-N3N3
chmod +x n3hcr Modulos/n3n3_bhttp_custom IA_N3N3/claro/bin/n3n3-hcr-server-linux-amd64
sudo bash install.sh
n3hcr
```

El menú busca el binario HCR localmente en `../IA_N3N3/claro/bin/` respecto de `Modulos/` y verifica su SHA-256 antes de instalarlo.

## Binario HCR

```text
SHA-256: 68a66ed49750965680315a60ce05260cdbb77c2b86b3a80938844cb4855fa085
```

El servidor HCR usa destino interno `127.0.0.1:22`, puerto configurable (por defecto `8080`) y perfiles `OPTIMIZADO` y `TURBO`.

## Menú

```text
[01] ACTIVAR HCR • GUIADO 8880
[02] INICIAR
[03] DETENER
[04] REINICIAR
[05] EDITAR CONFIGURACION
[06] PERFIL DE VELOCIDAD
[07] ESTADO / EXECSTART
[08] VER LOGS
[09] DESINSTALAR
[00] VOLVER
```

No reemplaza N3BHTTP, Proxy Claro ni UDP Gateway.
