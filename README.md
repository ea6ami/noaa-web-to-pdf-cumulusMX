# NOAA TXT to PDF (Web)

Script en **bash** que genera **un único PDF anual** a partir de los archivos **NOAA (.txt)**
generados por **Cumulus MX** y publicados en una carpeta web.

El PDF incluye:
- resumen **anual**
- **12 informes mensuales**

No deja archivos temporales, solo el PDF final.

---

## Requisitos (Debian / Ubuntu)

```bash
sudo apt update
sudo apt install -y curl enscript ghostscript poppler-utils iconv
```

---

## Descargar

```bash
wget https://raw.githubusercontent.com/ea6ami/noaa-web-to-pdf/main/noaa_web_a_pdf.sh
chmod +x noaa_web_a_pdf.sh
```

---

## Configuración

Editar la URL donde están los archivos NOAA:

```bash
nano noaa_web_a_pdf.sh
```

Modificar esta línea:

```bash
BASE_URL="https://www.ejemplo.com/Reports"
```

---

## Uso

```bash
./noaa_web_a_pdf.sh 2025
```

Genera:

```
NOAA_2025_COMPLETO.pdf
```

---

## Formato esperado en la web

```
NOAAYRYYYY.txt
NOAAMOmmYY.txt
```

Ejemplo:

```
NOAAYR2025.txt
NOAAMO0125.txt
NOAAMO0225.txt
...
NOAAMO1225.txt
```

---

## Licencia

MIT
