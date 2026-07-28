#!/usr/bin/env bash
set -euo pipefail

echo "Downloading kubeconform for validation..."
curl -sL https://github.com/yannh/kubeconform/releases/download/v0.6.7/kubeconform_linux_amd64.tar.gz | tar xz -C /tmp kubeconform
mkdir -p ~/.local/bin
mv /tmp/kubeconform ~/.local/bin/

echo "Running kubeconform validation on manifests..."
~/.local/bin/kubeconform -summary -strict k8s/
echo "Validation passed successfully!"
