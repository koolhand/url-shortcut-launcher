#!/bin/bash

# Check if a file path is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <path-to-url-file>"
  exit 1
fi

# Check if the file exists
if [ ! -f "$1" ]; then
  echo "Error: File not found at '$1'"
  exit 1
fi

# Extract the URL from the .url file
URL=$(grep -i '^URL=' "$1" | cut -d'=' -f2-)

# Check if a URL was found
if [ -z "$URL" ]; then
  echo "Error: No URL found in '$1'"
  exit 1
fi

# Launch the URL in the default browser
xdg-open "$URL"
