# Comment Convert — static site served by nginx:alpine
# Designed for Coolify on commentconvert.com

FROM nginx:alpine

# Replace the default server block with ours (Pretty URLs + security headers)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Only copy the static assets that should be public — no Dockerfile, no .git, no README
COPY index.html negative-comments.html privacy.html terms.html logo.svg robots.txt sitemap.xml /usr/share/nginx/html/
COPY fonts/*.woff2 /usr/share/nginx/html/fonts/
COPY blog/ /usr/share/nginx/html/blog/
COPY for/ /usr/share/nginx/html/for/

EXPOSE 80

# nginx's default CMD already runs the daemon in the foreground
