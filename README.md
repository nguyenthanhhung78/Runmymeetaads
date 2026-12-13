# Runmymeetaads — Durahome Facebook Ads & Sales Automation

Base: [pipeboard-co/meta-ads-mcp](https://github.com/pipeboard-co/meta-ads-mcp) (vendored in `vendor/meta-ads-mcp`, BSL 1.1 → Apache 2.0 on 2029-01-01).
Lets Claude create/manage Facebook & Instagram campaigns, creatives, budgets, targeting and insights (35 tools).

## Components
| Layer | Repo | Path | License |
|---|---|---|---|
| Ads management (campaigns, budgets, insights) | pipeboard-co/meta-ads-mcp | `vendor/meta-ads-mcp` | BSL 1.1 |
| Creative generation + Meta publishing (ads created PAUSED) + Ad Library import | krusemediallc/arcads-claude-code | `vendor/arcads-claude-code` | MIT |

| Paid-media audits/ops (Meta, TikTok…; read-only by default) | AgriciDaniel/claude-ads (plugin `paid-ads`, enabled in `.claude/settings.json`) | plugin | MIT |
| Shopee Open API v2 client (orders, products, vouchers, ads) | congminh1254/shopee-sdk | `marketplace/` (npm) | MIT |

Vetted, NOT installed: KaiyoDev/zalo-bot-js (Zalo not needed while sales are marketplace-only).

Arcads needs a paid Arcads account/API key. Setup for it: `cd vendor/arcads-claude-code && ./scripts/setup.sh`.

## Setup
1. `./setup.sh`
2. Create a Meta app + token (ads_management, ads_read) → put in `.env`
3. `set -a; . ./.env; set +a` then start Claude Code in this folder (`.mcp.json` registers the server)

## Status
- [x] Ads management layer installed, 617 tests pass
- [ ] Meta credentials (blocked on user)
- [ ] Durahome product catalog + creative/copy generator
- [ ] Sales layer (Messenger/Page inbox → lead handling, CAPI conversion tracking)
