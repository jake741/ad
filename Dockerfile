# Use the official LTS Ubuntu image
FROM ubuntu:22.04

# Avoid prompts from apt during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install essential dependencies, system tools, and the official Metasploit repository
RUN apt-get update && apt-get install -y \
    curl \
    gnupg \
    procps \
    && curl -https://githubusercontent.com > msfinstall \
    && chmod 755 msfinstall \
    && ./msfinstall \
    && rm msfinstall \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Expose Railway's target network port
EXPOSE 55553

# Copy the startup script into the container
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Run the startup script
CMD ["/start.sh"]
