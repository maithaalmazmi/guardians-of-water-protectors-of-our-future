FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
RUN cp /usr/share/nginx/html/index.html /usr/share/nginx/html/speakers.html && printf '%s\n' \
    'server {' \
    '    listen 80;' \
    '    server_name _;' \
    '    root /usr/share/nginx/html;' \
    '    index index.html;' \
    '    add_header Cache-Control "no-store, no-cache, must-revalidate" always;' \
    '    location / { try_files $uri $uri/ =404; }' \
    '}' > /etc/nginx/conf.d/default.conf && nginx -t
EXPOSE 80
