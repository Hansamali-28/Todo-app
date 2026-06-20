# Stage 1: Base image
# We use the official nginx image with the "alpine" tag.
# Alpine is a minimal Linux distribution, so this keeps the final image small and fast to download.
FROM nginx:alpine

# Stage 2: Copy application files into the image
# This copies our index.html (the entire TODO app) from the build context (our project folder)
# into nginx's default folder for serving static websites.
COPY index.html /usr/share/nginx/html/index.html

# Stage 3: Expose the port
# Nginx listens on port 80 by default inside the container.
# This line documents that the container will use port 80 (it doesn't publish it by itself -
# that happens later with "docker run -p").
EXPOSE 80

# Stage 4: Start the server
# This is the command that runs when the container starts.
# It runs nginx in the foreground ("daemon off") so the container keeps running
# instead of starting nginx and then immediately exiting.
CMD ["nginx", "-g", "daemon off;"]
