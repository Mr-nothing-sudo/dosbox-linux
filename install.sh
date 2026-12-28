bash
#!/usr/bin/env bash

set -e

# ==================================================
# 1. CHECK AND INSTALL DOSBOX
# ==================================================

echo "Checking DOSBox installation..."

if command -v dosbox >/dev/null 2>&1; then
    echo "DOSBox is already installed."
else
    echo "DOSBox is not installed. Installing..."

    sudo apt update
    sudo apt install -y dosbox
fi

# ==================================================
# 2. CREATE FIRST DESKTOP SHORTCUT
# ==================================================

FIRST_LOCATION="$HOME/.local/share/applications/turboc.desktop"

cat > "$FIRST_LOCATION" <<'EOF'
[Desktop Entry]
Version=1.0
Type=Application
Name=Turbo C++
Comment=Turbo C++ in DOSBox
Exec= /$HOME/turboc/turboc.sh
Icon= /$HOME/turboc/TURBOC/icons.png
Terminal=false
Categories=Development;Programming;
EOF

echo "First desktop shortcut created."

# ==================================================
# 3. CREATE SECOND DESKTOP SHORTCUT
# ==================================================

SECOND_LOCATION="$HOME/turboc/turboc.sh"

cat > "$SECOND_LOCATION" <<'EOF'
#!/bin/bash

dosbox -c "mount c ~" \
       -c "c:" \
       -c "cd turboc3" \
       -c "cd bin"\
       -c "tc.exe"
EOF

echo "Second desktop shortcut created."

# ==================================================
# 4. MOVE FILE
# ==================================================

SOURCE_FILE="$HOME/dosbox-linux/icons.png"
DESTINATION="/$HOME/turboc/TURBOC/icons.png"

mv "$SOURCE_FILE" "$DESTINATION"

echo "File moved successfully."

# ==================================================
# COMPLETE
# ==================================================

echo "All operations completed successfully."