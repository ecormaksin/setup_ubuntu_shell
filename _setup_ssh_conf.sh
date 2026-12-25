#!/usr/bin/env bash

SSH_DIR_PATH=$HOME/.ssh

[ ! -d "${SSH_DIR_PATH}" ] && mkdir "${SSH_DIR_PATH}" && chmod 700 "${SSH_DIR_PATH}"

tee "${SSH_DIR_PATH}/config" <<EOF >/dev/null
Include ./hosts/*/config

Host *
    ServerAliveInterval 15
    ConnectTimeout 10
    AddKeysToAgent yes
    IdentitiesOnly yes
    StrictHostKeyChecking accept-new
EOF
