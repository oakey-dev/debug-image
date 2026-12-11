FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

# Add this label to your Dockerfile
LABEL org.opencontainers.image.source=https://github.com/oakey-dev/debug-image

# Copy entrypoint script into the image
COPY --chmod=755 bin/* /usr/local/bin/
COPY zsh-zshrc.d-fixes.zsh /etc/zsh/zshrc.d/fixes.zsh

# allow specifying host commands (overwrites default) and/or additional host commands
# check bin/entrypoint.sh for defaults
ENV HOST_COMMANDS="" \
    HOST_COMMANDS_ADD="" \
    COMPLETION_COMMANDS_ADD=""
# default: PATH (alpine default) + detect k3s /host/opt/bin
ENV HOST_PATH=""

RUN apk update && apk add --no-cache \
    "atop-doc=2.12.1-r0" \
    "atop=2.12.1-r0" \
    "bash-completion-doc=2.18.0-r0" \
    "bash-completion=2.18.0-r0" \
    "bash-doc=5.3.9-r2" \
    "bash=5.3.9-r2" \
    "bind-doc=9.20.30-r1" \
    "bind-tools=9.20.30-r1" \
    "btop-doc=1.4.8-r0" \
    "btop=1.4.8-r0" \
    "ca-certificates-doc=20261020-r0" \
    "ca-certificates=20261020-r0" \
    "curl-doc=8.23.0-r0" \
    "curl=8.23.0-r0" \
    "ethtool-doc=7.2-r0" \
    "ethtool=7.2-r0" \
    "grml-zsh-config-doc=0.20.2-r0" \
    "grml-zsh-config=0.20.2-r0" \
    "htop-doc=3.5.3-r0" \
    "htop=3.5.3-r0" \
    "iftop-doc=1.0_pre4-r0" \
    "iftop=1.0_pre4-r0" \
    "inxi-doc=3.3.39.1-r0" \
    "inxi=3.3.39.1-r0" \
    "iotop-doc=0.6-r15" \
    "iotop=0.6-r15" \
    "iperf3-doc=3.22.1-r0" \
    "iperf3=3.22.1-r0" \
    "iproute2-doc=7.3.0-r0" \
    "iproute2-ss=7.3.0-r0" \
    "iproute2=7.3.0-r0" \
    "iputils-doc=20250605-r2" \
    "iputils=20250605-r2" \
    "jq-doc=1.8.2-r0" \
    "jq=1.8.2-r0" \
    "less-doc=710-r0" \
    "less=710-r0" \
    "man-db-doc=2.13.3-r0" \
    "man-db=2.13.3-r0" \
    "man-pages=6.18-r0" \
    "mtr-doc=0.96-r3" \
    "mtr=0.96-r3" \
    "vim-common=9.2.1352-r1" \
    "vim-doc=9.2.1352-r1" \
    "vim=9.2.1352-r1" \
    "nmap-doc=7.992-r0" \
    "nmap=7.992-r0" \
    "pstree-doc=2.40-r2" \
    "pstree=2.40-r2" \
    "py3-argcomplete=3.6.3-r1" \
    "python3-doc=3.14.11-r0" \
    "python3=3.14.11-r0" \
    "rsync-doc=3.5.2-r1" \
    "rsync=3.5.2-r1" \
    "tcpdump-doc=4.99.7-r0" \
    "tcpdump=4.99.7-r0" \
    "tmux-doc=3.8a-r0" \
    "tmux=3.8a-r0" \
    "tree-doc=2.3.2-r0" \
    "tree=2.3.2-r0" \
    "vnstat-doc=2.13-r1" \
    "vnstat=2.13-r1" \
    "wget-doc=1.25.0-r3" \
    "wget=1.25.0-r3" \
    "yq-go=4.54.1-r1" \
    "zsh-completions=0.35.0-r0" \
    "zsh-doc=5.9.2-r0" \
    "zsh=5.9.2-r0"

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["sleep", "inf"]
