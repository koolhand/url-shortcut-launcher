#!/bin/bash

set -e

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
SOURCE_LAUNCH_URL_SCRIPT_PATH="$SCRIPT_DIR/launch-url.sh"
TARGET_BIN_DIR="$HOME/.local/bin"
TARGET_LAUNCH_URL_SCRIPT_PATH="$TARGET_BIN_DIR/launch-url.sh"

echo "Installing URL Launcher..."

# Create ~/.local/bin directory
mkdir -p "$TARGET_BIN_DIR"

# Copy launch-url.sh to ~/.local/bin
echo "Copying launch-url.sh to $TARGET_BIN_DIR..."
cp "$SOURCE_LAUNCH_URL_SCRIPT_PATH" "$TARGET_LAUNCH_URL_SCRIPT_PATH"

# Make the script executable
chmod +x "$TARGET_LAUNCH_URL_SCRIPT_PATH"

# Create ~/.local/share/applications directory
mkdir -p ~/.local/share/applications

# Create the .desktop file
echo "Creating launch-url.desktop..."
cat << EOF > ~/.local/share/applications/launch-url.desktop
[Desktop Entry]
Type=Application
Name=URL Launcher
Exec=$TARGET_LAUNCH_URL_SCRIPT_PATH %u
MimeType=application/x-mswinurl;application/x-internet-shortcut
NoDisplay=true
EOF

# Create ~/.local/share/mime/packages directory
mkdir -p ~/.local/share/mime/packages

# Create the MIME type definition
echo "Creating url-shortcut.xml..."
cat << 'EOF' > ~/.local/share/mime/packages/url-shortcut.xml
<?xml version="1.0" encoding="UTF-8"?>
<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
  <mime-type type="application/x-internet-shortcut">
    <comment>Internet Shortcut</comment>
    <glob pattern="*.url"/>
  </mime-type>
</mime-info>
EOF

# Update the MIME database
echo "Updating MIME database..."
update-mime-database ~/.local/share/mime

# Set the default handler
echo "Setting default handler for .url files..."
xdg-mime default launch-url.desktop application/x-mswinurl
xdg-mime default launch-url.desktop application/x-internet-shortcut

# Check if ~/.local/bin is in PATH
if [[ ":$PATH:" != ":$TARGET_BIN_DIR:" ]]; then
  echo "Warning: $TARGET_BIN_DIR is not in your PATH."
  echo "Please add it to your shell's configuration file (e.g., ~/.bashrc, ~/.zshrc)."
  echo "For example: export PATH=\"$HOME/.local/bin:$PATH\""
fi

echo "Installation complete!"