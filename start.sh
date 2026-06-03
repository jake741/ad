#!/bin/bash

# Fallback port if Railway does not provide one
PORT=${PORT:-55553}

echo "Starting Metasploit RPC daemon on Ubuntu via port $PORT..."

# Start the globally available msfrpcd binary wrapper
# -F keeps it in the foreground so Railway knows the process is running.
# -S disables internal SSL (Railway handles public HTTPS automatically).
# -a binds to all internal network interfaces.
exec msfrpcd \
    -F \
    -S \
    -a 0.0.0.0 \
    -p $PORT \
    -U ${MSF_USER:-msf} \
    -P ${MSF_PASSWORD:-RailwaySecretPass123!}
