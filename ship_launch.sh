#!/usr/bin/env bash
set -e
TAG="hidden-delta-cosmic-harbor"
LIB="causal-chord.a"
URL="https://github.com/meliatarcen/vectorcloud/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -O2 -std=c++17 -pthread -o app main.cpp "$LIB" && ./app
