#!/usr/bin/env bash

curl -L -o /tmp/peco_linux_amd64.tar.gz https://github.com/peco/peco/releases/download/v0.6.0/peco_0.6.0_linux_amd64.tar.gz

tar -xzf /tmp/peco_linux_amd64.tar.gz -C /tmp

sudo mv /tmp/peco /usr/local/bin/
