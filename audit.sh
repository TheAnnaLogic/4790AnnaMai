#!/bin/bash

echo "--- System Audit Report ---"
echo "Date: $(date)"
echo "---------------------------"

# 1. Show OS Version
echo -e "\n - OS Version Information:"
if [ -f /etc/os-release ]; then
    grep -E '^(NAME|VERSION)=' /etc/os-release | sed 's/"//g'
else
    uname -a
fi

# 2. Show all users with Bash shell
echo -e "\n - Users with Bash Shell installed:"
grep "/bin/bash" /etc/passwd | cut -d: -f1

# 3. Show Open Ports
echo -e "\n - Open Ports (Listening):"
# Using 'ss' as it is the modern replacement for 'netstat'
ss -tulpn | grep LISTEN
