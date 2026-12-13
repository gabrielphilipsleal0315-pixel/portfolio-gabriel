#!/bin/sh
# Monta o site na pasta dist/ para o Cloudflare Pages.
# O endereço do site vem da variável SITE_URL (configurada no painel da Cloudflare).
# Exemplo: SITE_URL=https://lealweb.com.br sh build.sh
set -e

ORIGINAL="https://gabrielphilipsleal0315-pixel.github.io/portfolio-gabriel"
SITE_URL="${SITE_URL:-$ORIGINAL}"
SITE_URL="${SITE_URL%/}"

rm -rf dist
mkdir -p dist
cp -R index.html assets demos robots.txt sitemap.xml dist/

for f in dist/index.html dist/robots.txt dist/sitemap.xml; do
  sed -i "s#$ORIGINAL#$SITE_URL#g" "$f"
done

echo "Site pronto em dist/ com o endereço $SITE_URL"
