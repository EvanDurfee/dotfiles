#!/bin/bash

set -euo pipefail


cat <<'EOF'
===================================================
Disable gnome keyring ssh-agent
===================================================
EOF

# Ensure profile is configured when running on a fresh system
if [ -z "${DOTFILES_PROFILE_LOADED:-}" ]; then . ~/.bash_profile; fi


# Mask the gnome keyring ssh-agent in favor of bitwarden

systemctl --user disable --now ssh-agent.socket ssh-agent.service gcr-ssh-agent.socket
systemctl --user mask ssh-agent.socket ssh-agent.service gcr-ssh-agent.socket
