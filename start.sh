#!/usr/bin/env bash
set -euo pipefail
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"

/usr/bin/time -p npm install --no-audit --no-fund
/usr/bin/time -p npm run build
PROJECT_DIR="$PROJECT_DIR" /usr/bin/time -p node -e 'const fs=require("node:fs"); const p=process.env.PROJECT_DIR; const out="/home/runner/work/_temp/omgithub-web/deployment-output.json"; fs.mkdirSync(require("node:path").dirname(out),{recursive:true}); fs.writeFileSync(out,JSON.stringify({project:p,directory:require("node:path").resolve(p,"dist")}));'
/usr/bin/time -p python3 -m http.server "$PORT" --bind 0.0.0.0 --directory "$PROJECT_DIR/dist"
