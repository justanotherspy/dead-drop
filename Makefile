.PHONY: install dev build typecheck lint lint-fix test test-watch semgrep integration deploy

install:
	bun install --frozen-lockfile

dev:
	bun x wrangler dev

build:
	bun x wrangler deploy --dry-run --outdir dist

typecheck:
	bun check

lint:
	bun lint && bun fmt --check

lint-fix:
	bun lint --fix && bun fmt

test:
	bun x vitest run

test-watch:
	bun x vitest

# Static analysis (Semgrep CE). Run before opening a PR. Pinned rule packs so
# local and CI results match.
semgrep:
	semgrep scan --config p/typescript --config p/javascript --config p/secrets --error

# Boots `wrangler dev` locally and exercises the ingest endpoint end-to-end.
# With real Slack creds in .dev.vars, the local consumer posts to the channel.
integration:
	./scripts/integration.sh

deploy:
	bun x wrangler deploy
