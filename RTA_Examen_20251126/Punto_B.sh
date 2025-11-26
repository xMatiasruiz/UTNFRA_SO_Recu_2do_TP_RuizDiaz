#!/bin/bash

cat <<EOF > /tmp/animales.txt
2024119 - Animal: Pato - Habitat: TO
2024119 - Animal: Perro - Habitat: TM
2024119 - Animal: Gallina - Habitat: TO
2024119 - Animal: Ballena - Habitat: AG
2024119 - Animal: Gato - Habitat: TM
EOF

BASE_DIR="/home/mruizdiaz/RTA_Examen_20251126/tmp/animales"

mkdir -p "$BASE_DIR"/agua
mkdir -p "$BASE_DIR"/tierra/mamiferos
mkdir -p "$BASE_DIR"/tierra/oviparos

INPUT="/tmp/animales.txt"

while IFS= read -r linea; do

    animal=$(echo "$linea" | awk -F "Animal: " '{print $2}' | awk -F " -" '{print $1}')
    habitat=$(echo "$linea" | awk -F "Habitat: " '{print $2}')

    case "$habitat" in
        TM) destino="$BASE_DIR/tierra/mamiferos" ;;
        TO) destino="$BASE_DIR/tierra/oviparos" ;;
        AG) destino="$BASE_DIR/agua" ;;
        *)
            destino="$BASE_DIR/desconocido"
            mkdir -p "$destino"
            ;;
    esac

    echo "$linea" > "$destino/${animal}.txt"

done < "$INPUT" 

