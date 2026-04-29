#!/bin/bash
set -e

export PATH="$PATH:/home/runner/flutter/bin"

echo "Building Flutter web app..."
flutter build web --release --pwa-strategy=none

echo "Starting server on port 5000..."
node serve.js
