#!/usr/bin/env bash
set -e

# Install Jupyter, gdown and OhMyRunPod
pip3 install -U --no-cache-dir jupyterlab \
    jupyterlab_widgets \
    ipykernel \
    ipywidgets \
    gdown \
    OhMyRunPod

# Install code-server
curl -fsSL https://code-server.dev/install.sh | sh

# Install VS Code extensions from local VSIX files
code-server --install-extension /tmp/RSIP-Vision.nvidia-smi-plus-1.0.1.vsix
code-server --install-extension /tmp/vscode-ext.sync-rsync-0.36.0.vsix

# Install VS Code extensions
code-server --install-extension ms-python.python
code-server --install-extension ms-toolsai.jupyter
code-server --install-extension ms-toolsai.vscode-jupyter-powertoys

# Pre-install Jupyter kernel
python3 -m ipykernel install --name "python3" --display-name "Python 3"

# Install RunPod File Uploader
curl -sSL https://github.com/kodxana/RunPod-FilleUploader/raw/main/scripts/installer.sh -o installer.sh && \
    chmod +x installer.sh && \
    ./installer.sh

# Install rclone
curl https://rclone.org/install.sh | bash

# Update rclone
rclone selfupdate

# Install runpodctl
wget "https://github.com/runpod/runpodctl/releases/download/${RUNPODCTL_VERSION}/runpodctl-linux-amd64" -O runpodctl && \
    chmod a+x runpodctl && \
    mv runpodctl /usr/local/bin

# Install croc
CROC_TARBALL="croc_${CROC_VERSION}_Linux-64bit.tar.gz"
curl -fsSL "https://github.com/schollz/croc/releases/download/${CROC_VERSION}/${CROC_TARBALL}" -o "/tmp/${CROC_TARBALL}" && \
    curl -fsSL "https://github.com/schollz/croc/releases/download/${CROC_VERSION}/croc_${CROC_VERSION}_checksums.txt" -o /tmp/croc_checksums.txt && \
    awk -v tarball="${CROC_TARBALL}" '$2 == tarball' /tmp/croc_checksums.txt | (cd /tmp && sha256sum -c -) && \
    tar -xzf "/tmp/${CROC_TARBALL}" -C /usr/local/bin croc croc-update && \
    chmod a+x /usr/local/bin/croc /usr/local/bin/croc-update && \
    rm -f "/tmp/${CROC_TARBALL}" /tmp/croc_checksums.txt

# Install speedtest CLI
curl -s https://packagecloud.io/install/repositories/ookla/speedtest-cli/script.deb.sh | bash && \
    apt install -y speedtest
