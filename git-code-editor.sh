#!/data/data/com.termux/files/usr/bin/bash
# Open file in code-server (VS Code)
file="$1"
# Launch code-server if not already running
if ! pgrep -x "code-server" > /dev/null; then
    nohup code-server >/dev/null 2>&1 &
    sleep 3
fi
# Open file in code-server
code-server --reuse-window "$file"
