#!/usr/bin/env bash
# Publie la page d'accueil sur https://benross.ch
set -euo pipefail
cd "$(dirname "$0")"
sudo cp /var/www/benross/index.html "/var/www/benross/index.prev.html"
sudo install -m 644 -o www-data -g www-data index.html /var/www/benross/index.html
echo "Publié. Version précédente : /var/www/benross/index.prev.html"
