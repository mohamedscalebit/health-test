FROM nginx:1.27-alpine
EXPOSE 80
CMD ["sh","-c","nginx; sleep 90; exit 1"]
