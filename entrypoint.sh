#!/bin/bash

set -euxo pipefail

if ! command -v git >/dev/null 2>&1; then
    apt update
    apt install git -y
fi

if [ ! -d /home/node/green-coding/green-metrics-tool ]; then
    git clone https://github.com/green-coding-solutions/green-metrics-tool /home/node/green-coding/green-metrics-tool
    chown -R node:node /home/node/green-coding/green-metrics-tool
fi

if [ ! -d /home/node/green-coding/documentation ]; then
    git clone https://github.com/green-coding-solutions/documentation /home/node/green-coding/documentation
    chown -R node:node /home/node/green-coding/documentation
fi

if [ ! -d /home/node/green-coding/eco-ci-energy-estimation ]; then
    git clone https://github.com/green-coding-solutions/eco-ci-energy-estimation /home/node/green-coding/eco-ci-energy-estimation
    chown -R node:node /home/node/green-coding/eco-ci-energy-estimation
fi

if ! grep -qxF "alias gmt" ~/.bashrc; then
    echo "alias gmt='cd ~/green-coding/green-metrics-tool'" >> /home/node/.bashrc
    echo "alias eco-ci='cd ~/green-coding/eco-ci-energy-estimation'"  >> /home/node/.bashrc
    echo "alias docs='cd ~/green-coding/documentation'"  >> /home/node/.bashrc
fi

npm install -g @google/gemini-cli # run always as it will update

tail -f /dev/null # keep container open