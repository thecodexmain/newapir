FROM php:8.2-fpm-alpine

# Install Nginx and Supervisor
RUN apk add --no-cache nginx supervisor curl libpng-dev libxml2-dev

# Copy custom configurations
COPY nginx.conf /etc/nginx/nginx.conf
COPY fpm.conf /usr/local/etc/php-fpm.d/www.conf
COPY php.ini /usr/local/etc/php/conf.d/custom.ini
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY entrypoint.sh /usr/local/bin/entrypoint.sh

# Make entrypoint script executable
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set working directory
WORKDIR /var/www/html

# Copy index.php
COPY index.php .

# Expose default HTTP port
EXPOSE 80

# Run entrypoint
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
