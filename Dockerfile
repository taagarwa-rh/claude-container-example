FROM node:20-slim

# Create a non-root user for safer execution
RUN useradd -m -u 1001 claude

# Install Claude Code CLI globally
RUN npm install -g @anthropic-ai/claude-code

# Set the working directory
WORKDIR /workspace

# GCLOUD AUTH ONLY
# Make the gcloud folder and change the owner to claude
RUN mkdir -p /workspace/.config/gcloud && \
    echo '' > /workspace/.config/gcloud/application_default_credentials.json && \
    chown -R claude:claude /workspace/.config/gcloud

# Switch to non-root user
USER claude

ENTRYPOINT ["/bin/bash"]