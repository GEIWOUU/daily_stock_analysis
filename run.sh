#!/bin/bash
# daily_stock_analysis wrapper - sources Hermes .env for API keys
set -e

HERMES_ENV="$HOME/.hermes/.env"
PROJECT_DIR="/Users/a123456/daily_stock_analysis"

# Copy project to permanent location if not there
if [ ! -d "$PROJECT_DIR" ]; then
    cp -r /private/tmp/daily_stock_analysis "$PROJECT_DIR"
fi

cd "$PROJECT_DIR"

# Load Hermes env vars (skip Chrome path line that errors)
set +e
source "$HERMES_ENV" 2>/dev/null
set -e

# Ensure Telegram chat ID
export TELEGRAM_CHAT_ID="${TELEGRAM_CHAT_ID:-7895751233}"

# Run analysis
exec python main.py "$@"
