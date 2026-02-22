#!/bin/bash
set -e

echo "Setting up Claude Code + Playwright environment..."

# Auth check snippet injected into interactive shells
read -r -d '' AUTH_CHECK <<'SNIPPET' || true
# -----------------------------------------------
# Claude Code authentication check
# -----------------------------------------------
__claude_auth_check() {
    # Already authenticated via environment variable
    [ -n "$ANTHROPIC_API_KEY" ] && return 0

    # Config file present and non-empty indicates a prior login
    [ -f "$HOME/.claude.json" ] && [ -s "$HOME/.claude.json" ] && return 0

    # Not authenticated — show guidance
    echo ""
    echo "================================================"
    echo "  Claude Code: 認証が必要です"
    echo "================================================"
    echo "  次のコマンドを実行してログインしてください:"
    echo ""
    echo "    claude"
    echo ""
    echo "  または Anthropic API キーを直接設定:"
    echo "    export ANTHROPIC_API_KEY=sk-ant-..."
    echo "================================================"
    echo ""
}
__claude_auth_check
SNIPPET

# Append to .bashrc
{
    echo ""
    echo "$AUTH_CHECK"
} >> "$HOME/.bashrc"

# Append to .zshrc if it exists (devcontainer images default to zsh)
if [ -f "$HOME/.zshrc" ]; then
    {
        echo ""
        echo "$AUTH_CHECK"
    } >> "$HOME/.zshrc"
fi

# Verify tool installations
echo ""
echo "Installation check:"
printf "  Claude Code : "; claude --version 2>&1 | head -1
printf "  Playwright  : "; playwright --version 2>&1 | head -1
printf "  Node.js     : "; node --version
printf "  Chromium    : "; ls /usr/local/ms-playwright/ 2>/dev/null | grep -m1 chromium || echo "see /usr/local/ms-playwright/"
echo ""
echo "Setup complete."
echo ""
echo "Next step: open a new terminal and run 'claude' to authenticate."
echo ""
echo "------------------------------------------------"
echo "  Playwright CLI — available commands"
echo "------------------------------------------------"
echo "  playwright test              # run tests"
echo "  playwright codegen [url]     # record & generate test code"
echo "  playwright show-report       # open HTML report"
echo "  playwright show-trace        # open trace viewer"
echo ""
echo "  Claude Code can run these on your behalf."
echo "  (pre-authorized in .claude/settings.json)"
echo "------------------------------------------------"
