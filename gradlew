#!/bin/sh
set -e

GRADLE_VERSION="8.11.1"
WRAPPER_DIR="$HOME/.gradle/wrapper/dists/gradle-${GRADLE_VERSION}-bin"
GRADLE_BIN="$WRAPPER_DIR/gradle-${GRADLE_VERSION}/bin/gradle"

if [ ! -x "$GRADLE_BIN" ]; then
  mkdir -p "$WRAPPER_DIR"
  curl -sSL "https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip" -o "/tmp/gradle-${GRADLE_VERSION}-bin.zip"
  unzip -q -o "/tmp/gradle-${GRADLE_VERSION}-bin.zip" -d "$WRAPPER_DIR"
  rm -f "/tmp/gradle-${GRADLE_VERSION}-bin.zip"
fi

exec "$GRADLE_BIN" "$@"
