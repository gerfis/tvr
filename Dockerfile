# Use nginx alpine for a small image size
FROM nginx:alpine

# Copy the static website files to the nginx public directory
COPY index.html /usr/share/nginx/html/
COPY images/ /usr/share/nginx/html/images/
COPY static/ /usr/share/nginx/html/static/

# The default nginx port is 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
