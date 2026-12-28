FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
  git git-lfs gnupg flex bison build-essential zip unzip curl \
  zlib1g-dev libc6-dev-i386 x11proto-core-dev libx11-dev lib32z1-dev \
  libgl1-mesa-dev libxml2-utils xsltproc fontconfig python3 \
  python-is-python3 rsync ccache bc lz4 zstd libssl-dev openssh-client \
  && rm -rf /var/lib/apt/lists/*
RUN curl -o /usr/local/bin/repo https://storage.googleapis.com/git-repo-downloads/repo \
  && chmod +x /usr/local/bin/repo
