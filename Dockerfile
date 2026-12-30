
FROM nginx:latest

LABEL maintainer="devops-practice"

RUN apt-get update && \
    apt-get install -y curl vim wget net-tools

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
