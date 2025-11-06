FROM ubuntu:24.04

RUN apt-get update && apt-get install -y \
    sudo \
    bash \
    iputils-ping \
    curl \
    wget \
    net-tools \
    iproute2 \
    dnsutils \
    vim \
    less \
    htop \
    unzip \
    git \
    python3 \
    python3-pip \
    nodejs \
    npm \
    openjdk-17-jdk \
    build-essential \
    openmpi-bin \
    libopenmpi-dev \
    cmake \
    libtool \
    pkg-config \ 
    libboost-all-dev \
    libssl-dev \
    libcurl4-openssl-dev \ 
    zip \ 
    unzip \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash smallcat && echo "smallcat ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER smallcat
WORKDIR /home/smallcat
