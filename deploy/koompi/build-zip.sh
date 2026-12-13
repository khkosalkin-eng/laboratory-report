#!/bin/sh
# Builds laboratory.zip for KOOMPI Cloud: the app files plus an nginx server.
# Run from the repository root: sh deploy/koompi/build-zip.sh
set -e
out="$(pwd)/laboratory.zip"
tmp="$(mktemp -d)"
mkdir "$tmp/site"
cp -r index.html sw.js manifest.webmanifest icons "$tmp/site/"
cp deploy/koompi/Dockerfile deploy/koompi/nginx.conf "$tmp/"
rm -f "$out"
(cd "$tmp" && zip -qr "$out" Dockerfile nginx.conf site)
rm -rf "$tmp"
echo "Built $out ($(wc -c < "$out") bytes)"
