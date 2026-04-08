#!/bin/bash
set -e

BIN_URL="https://github.com/nic-wq/repo/releases/download/0.0.1/repo"
INSTALL_DIR="$HOME/.local/bin"

mkdir -p "$INSTALL_DIR"

echo "Downloading repo..."
wget -q --show-progress "$BIN_URL" -O /tmp/repo

echo "Installing to $INSTALL_DIR/repo..."
mv /tmp/repo "$INSTALL_DIR/repo"
chmod +x "$INSTALL_DIR/repo"

echo ""
echo "repo installed successfully!"
echo ""
echo "If 'repo' is not found, add this to your ~/.bashrc or ~/.zshrc:"
echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
