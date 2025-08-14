#!/bin/sh

set -e

# Check filebrowser health
PORT=${FB_PORT:-$(cat /config/settings.json | sh /JSON.sh | grep '\["port"\]' | awk '{print $2}')}
ADDRESS=${FB_ADDRESS:-$(cat /config/settings.json | sh /JSON.sh | grep '\["address"\]' | awk '{print $2}' | sed 's/"//g')}
ADDRESS=${ADDRESS:-localhost}

# Check both filebrowser and nginx
wget -q --spider http://$ADDRESS:$PORT/health || exit 1
wget -q --spider http://localhost:80/ || exit 1
