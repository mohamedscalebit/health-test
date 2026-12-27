FROM nginx:1.27-alpine
EXPOSE 80
HEALTHCHECK --interval=10s --timeout=3s --retries=3 CMD [ $(( $(date +%s) - $(stat -c %Y /run/nginx.pid) )) -lt 120 ]
