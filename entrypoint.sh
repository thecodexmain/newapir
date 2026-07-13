#!/bin/sh

# Set the port Nginx will listen on (default to 80 if PORT is not set)
PORT_NUMBER=${PORT:-80}
echo "Configuring Nginx to listen on port: $PORT_NUMBER"

# Replace LISTEN_PORT placeholder in nginx.conf
sed -i "s/LISTEN_PORT/$PORT_NUMBER/g" /etc/nginx/nginx.conf

# Start supervisord
exec supervisord -c /etc/supervisor/conf.d/supervisord.conf
