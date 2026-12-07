#!/bin/bash

SUSPECTS="bash|sh|nc|ncat|python|python3|perl"

echo "Scanning live network sockets for suspicious shells..."
echo "------------------------------------------------------"

HITS=$(ss -tunap 2>/dev/null | grep -E "\"($SUSPECTS)\"")

if [ -z "$HITS" ]; then
    echo "[+] Clean: No shells or scripting engines holding network sockets."
else
    echo "[!] ALERT: Potential reverse shell / suspicious socket detected!"
    echo "$HITS"
fi
