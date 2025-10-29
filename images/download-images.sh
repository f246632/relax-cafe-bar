#!/bin/bash
# Download images from Google Photos URLs
urls=(
"https://lh3.googleusercontent.com/p/AF1QipM3TA5M8lTxoJwAeHqvqRqHIeCVuM8KgRAHGvd9=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipPSrJCRl_S2_l6jvYTvpE77XEZjHiROq8k6uNMb=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AG0ilSyjxglPHH3qg_79Oj97M5t_VBYQ-YC0Sx-ObV-GPLTNYWl6_0IjVQYz74ZrKEq573gbiGNMCjHiIZniyu5Yu9YGfhCdlQQtv4rIzwKSGCIBDvIeRr9jvlT1d1mqDcMafGtpjb2VeHjJwjVJ=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AG0ilSx9adhHiHuzgrCzQfgppNnLXbFNw3JDk-Vr4NpQMJ5mChYMjGN49DdGHtlT5-r2LPChGDMELm8IMyUOg2wWPazRD1xi5vNHa15RbA15it_6IoKiqEjus8dnGV2_UM3ue9Sv-Gi4=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AG0ilSzVFg6yovpVMp9D8QCBHeon3MurtPgrrkrKy4ge7xZvdX8tTM9hoGMCdSY2UYqnIKnxe5TT10LFH1_nsV7BoMNXoXUteOkrmgkufc69UJtOEouGw4YnYWPpz5LMi_JOLtfHTDrXv9J5Z6ih=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AG0ilSw6t0-5ZnqlYX0nlFwxhqJesS9My1VBbLkKr3M5kajdMowBY8HhoRcjiZ4JGcZcFlbz_3PAud5oQMSUPwgtsDBnha9EH8xgQE85rbKS90qr6RDTt8NEgZZAL9k0SO6pkOc6NGBN=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AG0ilSzod5UoG5SI6hdGUp0x8YbkJeEfMe4AnNrOoILxY3ZQiYUnWAyitctqY3Ol4sXaa5JgIV0ak1flzSHoi5AEHsBbDZRXz4bNZ_jqar-93tS-H-KyhB5QBJjiMj_mo-pcMZrIoofMtQ=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipOGhioIQNZtJOklP86qJA0CkiEDMr3GnA7mf78o=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipP9nKO1XslwygQToVG0Klgzxso_NlUkmn4rBDkD=w1920-h1080-k-no"
)

counter=1
for url in "${urls[@]}"; do
  echo "Downloading image $counter..."
  curl -s -L "$url" -o "image-$counter.jpg"
  counter=$((counter + 1))
done

echo "Downloaded ${#urls[@]} images successfully"
