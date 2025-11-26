#!/bin/bash

# 1. Create a temporary 'sandbox' directory
TMP_DIR=$(mktemp -d)
echo "Working in temporary directory: $TMP_DIR"

# 2. Check and install dependencies
# 'zstd' is required to decompress the archive.
sudo apt update && sudo apt install -y curl wget zstd

# 3. Detect System Architecture (x86_64 vs aarch64)
ARCH=$(uname -m)
echo "Detected system architecture: $ARCH"

if [ "$ARCH" = "x86_64" ]; then
    SEARCH_PATTERN="x86_64-linux-gnu.tar.zst"
elif [ "$ARCH" = "aarch64" ]; then
    SEARCH_PATTERN="aarch64-linux-gnu.tar.zst"
else
    echo "❌ Error: Unsupported architecture ($ARCH). This script only supports x86_64 and aarch64."
    rm -rf "$TMP_DIR"
    exit 1
fi

# 4. Move into the temporary directory
cd "$TMP_DIR"

# 5. Fetch the Clean URL for the latest version
# We use 'cut -d '"' -f 4' to safely extract the URL from the JSON without extra characters.
echo "Searching for the latest version for $ARCH..."
DL_URL=$(curl -s https://api.github.com/repos/microsoft/edit/releases/latest \
  | grep "browser_download_url.*$SEARCH_PATTERN" \
  | cut -d '"' -f 4 \
  | head -n 1)

if [ -z "$DL_URL" ]; then
    echo "❌ Error: Could not find a download URL. GitHub API might be rate-limited."
    cd - > /dev/null
    rm -rf "$TMP_DIR"
    exit 1
fi

# 6. Download with progress bar
echo "Downloading from: $DL_URL"
wget -q --show-progress -O msedit_pkg.tar.zst "$DL_URL"

# Verify the file is not empty before trying to extract
if [ ! -s msedit_pkg.tar.zst ]; then
    echo "❌ Error: Download failed (file is empty)."
    cd - > /dev/null
    rm -rf "$TMP_DIR"
    exit 1
fi

# 7. Extract the archive
echo "Extracting..."
tar -I zstd -xf msedit_pkg.tar.zst

# 8. Install the binary
# We assume the binary inside is named 'edit'
if [ -f "edit" ]; then
    sudo install -m 0755 edit /usr/local/bin/msedit
    echo "✅ Success! Installed to /usr/local/bin/msedit"
else
    echo "❌ Error: Binary 'edit' not found after extraction."
    ls -la
fi

# 9. Cleanup
cd - > /dev/null
rm -rf "$TMP_DIR"

echo "Cleaning up temporary files... Done."