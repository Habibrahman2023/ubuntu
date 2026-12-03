FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && \
    apt-get install -y ttyd bash curl wget git nano sudo && \
    rm -rf /var/lib/apt/lists/*

# Render sets $PORT; ttyd serves a web terminal on it
# Change user:password below before deploying!
CMD ["sh", "-c", "ttyd -p ${PORT:-10000} -W -c admin:changeme bash"]
