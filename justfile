chrome := env("CHROME", "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome")

# List the recipes
default:
    @just --list

# Print a proposal's page to the PDF beside it, for example `just pdf calm-look`
pdf name:
    #!/usr/bin/env bash
    set -euo pipefail
    profile=$(mktemp -d)
    trap 'rm -rf "$profile"' EXIT
    "{{ chrome }}" --headless=new --user-data-dir="$profile" --allow-file-access-from-files --blink-settings=preferredColorScheme=1 --no-pdf-header-footer --virtual-time-budget=5000 --print-to-pdf="$PWD/site/{{ name }}/{{ name }}.pdf" "file://$PWD/site/{{ name }}/index.html"

# Check the links between the pages, as CI does
links:
    lychee --offline --no-progress --include-fragments site

# Lint the Markdown, as CI does
lint:
    pnpm dlx markdownlint-cli2

# Run every check CI runs that needs no GitHub
ci: lint links

# Serve the pages on http://localhost:8000
serve:
    python3 -m http.server --bind 127.0.0.1 --directory site 8000
