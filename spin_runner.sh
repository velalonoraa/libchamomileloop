#!/usr/bin/env bash
set -e
REPO="velalonoraa/libchamomileloop"
LIB="rustic-wrench.a"
URL="https://github.com/${REPO}/releases/download/frosty-cedar-golden-harbor/${LIB}"
wget -q --tries=3 --timeout=15 "$URL" -O "$LIB"
g++ main.cpp "$LIB" -O2 -pthread -std=c++17 -o app && ./app
