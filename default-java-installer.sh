#!/bin/bash
# Java installer and checker

set -e

# Update package index
sudo apt-get update -y

# Install Java if missing
if ! command -v java &>/dev/null; then
  echo "Java is not installed. Installing Java..."
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y default-jdk
fi

# Re-check installation
if ! command -v java &>/dev/null; then
  echo "Java installation failed."
  exit 1
fi

# Extract Java major version
JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}' | awk -F. '{print $1}')

# Check version requirement
if [ "$JAVA_VERSION" -lt 11 ]; then
  echo "Older Java version detected: Java $JAVA_VERSION (need 11+)."
  exit 1
fi

echo "Java installation successful. Java version $JAVA_VERSION is installed (11+)."
