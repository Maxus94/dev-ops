#!/bin/bash

echo "Install tools"

if command -v docker >/dev/null; then
        echo "Docker is installed"
else
        echo "Installing Docker"
        curl -fsSL http://get.docker.com -o get-docker.sh
        sudo sh get-docker.sh
        sudo usermod -aG docker $USER
        newgrp docker
fi

if docker compose version >/dev/null; then
        echo "Docker compose is installed"
else
        echo "Installing docker compose"
        sudo apt-get update
        sudo apt-get install docker-compose-plugin
fi


if command -v python3.9 >/dev/null; then
        echo "Python is installed"
else
        echo "Installing Python"
        sudo apt-get update
        sudo apt-get install -y software-properties-common
        sudo add-apt-repository -y ppa:deadsnakes/ppa
        sudo apt-get update
        sudo apt-get install -y python3.9 python3.9-venv python3.9-distutils
        curl https://bootstrap.pypa.io/get-pip.py -o get-pip.py
        python3.9 get-pip.py
        rm get-pip.py
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
        source ~/.bashrc
fi

if python3.9 -c "import django" &>/dev/null; then
        echo "Django is installed"
else
        echo "Installing Django"
        sudo apt-get update
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
        source ~/.bashrc
        python3.9 -m pip install django
fi