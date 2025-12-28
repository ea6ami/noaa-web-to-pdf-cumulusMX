#!/bin/bash
set -euo pipefail

BASE_URL="https://www.xxxxxx.xxx/Reports"

YEAR="${1:-}"
if [[ -z "$YEAR" ]]; then
  echo "Uso: ./noaa_web_a_pdf.sh <AÑO>"
  exit 2
fi

YY=$(printf "%02d" $((YEAR % 100)))

need() { command -v "$1" >/dev/null 2>&1 || { echo "ERROR: falta $1"; exit 1; }; }
need curl
need iconv
need enscript
need ps2pdf
need pdfunite

# Directorio temporal (se borra solo)
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

fetch() {
  curl -fsSL "$BASE_URL/$1" -o "$TMP/$1"
}

# Descargar anual + 12 meses
fetch "NOAAYR${YEAR}.txt"
for m in 01 02 03 04 05 06 07 08 09 10 11 12; do
  fetch "NOAAMO${m}${YY}.txt"
done

txt_to_pdf() {
  iconv -f UTF-8 -t ISO-8859-1//TRANSLIT "$1" \
    | enscript -B -f Courier10 -o - \
    | ps2pdf - "$2"

  if [[ ! -s "$2" ]] || [[ $(stat -c%s "$2") -lt 1500 ]]; then
    echo "ERROR: PDF vacío"
    exit 1
  fi
}

PDFS=()

p_anual="$TMP/ANUAL.pdf"
txt_to_pdf "$TMP/NOAAYR${YEAR}.txt" "$p_anual"
PDFS+=("$p_anual")

for m in 01 02 03 04 05 06 07 08 09 10 11 12; do
  p="$TMP/${m}.pdf"
  txt_to_pdf "$TMP/NOAAMO${m}${YY}.txt" "$p"
  PDFS+=("$p")
done

FINAL="NOAA_${YEAR}_COMPLETO.pdf"
pdfunite "${PDFS[@]}" "$FINAL"

echo "OK -> $FINAL"
