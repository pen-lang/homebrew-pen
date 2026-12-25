#!/bin/sh

set -e

rm -rf tmp
mkdir -p tmp

git clone https://github.com/raviqqe/turtle-build tmp/turtle

version=$(sed -n 's/^version = "\(.*\)"$/\1/p' tmp/turtle/Cargo.toml)
sed=$(command -v gsed || echo sed)

"${sed}" -i "s%^  url .*%  url \"https://github.com/raviqqe/turtle/archive/refs/tags/v${version}.tar.gz\"%" Formula/turtle.rb

curl -fsSL -o tmp/turtle.tar.gz "https://github.com/raviqqe/turtle-build/archive/refs/tags/v${version}.tar.gz"
hash=$(shasum -a 256 tmp/turtle.tar.gz)

"${sed}" -i "s/^  sha256 .*/  sha256 \"${hash%% *}\"/" Formula/turtle.rb
