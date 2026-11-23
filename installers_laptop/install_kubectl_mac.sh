
#!/bin/bash
set -e
set -x

# Detect macOS architecture
ARCH=$(uname -m)

if [[ "$ARCH" == "arm64" ]]; then
    K8S_ARCH="arm64"       # Apple Silicon (M1/M2/M3/M4)
elif [[ "$ARCH" == "x86_64" ]]; then
    K8S_ARCH="amd64"       # Intel Mac
else
    echo "Unsupported architecture: $ARCH"
    exit 1
fi

# Kubernetes version
K8S_VERSION="v1.31.0"

# Download kubectl for macOS
curl -LO "https://dl.k8s.io/release/${K8S_VERSION}/bin/darwin/${K8S_ARCH}/kubectl"

# Create a folder for CLI tools
mkdir -p "$HOME/bin"

# Move kubectl to bin
mv kubectl "$HOME/bin/kubectl"

# Make executable
chmod +x "$HOME/bin/kubectl"

# Detect shell configuration file
if [[ "$SHELL" == */zsh ]]; then
    SHELL_RC="$HOME/.zshrc"
else
    SHELL_RC="$HOME/.bashrc"
fi

# Add bin directory to PATH if missing
if [[ ":$PATH:" != *":$HOME/bin:"* ]]; then
    echo 'export PATH="$HOME/bin:$PATH"' >> "$SHELL_RC"
    export PATH="$HOME/bin:$PATH"
fi

# Verify installation
kubectl version --client

echo "kubectl installation completed successfully!"

