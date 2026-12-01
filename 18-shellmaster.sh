#!/usr/bin/env bash

# Display ports with a listening socket on this Linux server.
set -u

if command -v ss >/dev/null 2>&1; then
	ss -tuln
elif command -v netstat >/dev/null 2>&1; then
	netstat -tuln
    echo "Warning: 'netstat' is deprecated. Consider using 'ss' instead." >&2
else
	echo "Error: neither 'ss' nor 'netstat' is installed." >&2
	exit 1
fi
