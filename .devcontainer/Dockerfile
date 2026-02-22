FROM mcr.microsoft.com/devcontainers/javascript-node:1-22-bookworm

# Install Claude Code globally
RUN npm install -g @anthropic-ai/claude-code

# Install Playwright system-wide
# Browsers are installed to a shared location accessible by all users
ENV PLAYWRIGHT_BROWSERS_PATH=/usr/local/ms-playwright

RUN npm install -g playwright && \
    playwright install --with-deps chromium && \
    chmod -R 755 /usr/local/ms-playwright
