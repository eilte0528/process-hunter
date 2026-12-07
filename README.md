# Suspicious Process & Reverse Shell Hunter

A lightweight Bash threat-hunting script that inspects active TCP/UDP network sockets to detect command shells or scripting engines (`bash`, `sh`, `nc`, `ncat`, `python`, `python3`, `perl`) holding live network connections.

## Concepts Practiced
- **Live Socket Inspection (`ss -tunap`):** Enumerating active TCP/UDP connections, listening ports, and owning Process IDs (PIDs) without DNS resolution delays.
- **Extended Regex Filtering (`grep -E`):** Matching exact quoted process names in `ss` output to avoid false positives on legitimate utilities like `ssh`.
- **Safe Process Simulation (`$!` and `kill`):** Capturing background process IDs dynamically to test detection rules and clean up test listeners safely.

## Usage

Make the script executable:
```bash
chmod +x hunter.sh

