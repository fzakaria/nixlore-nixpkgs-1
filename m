From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] dprint: 0.49.1 -> 0.50.0 and remove test util
Date: Mon, 02 Jun 2025 17:22:17 +0000
Message-ID: <413292.r2889332387@nixpkgs.nixlore.dev>
In-Reply-To: <413292@nixpkgs.nixlore.dev>
References: <413292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413292#pullrequestreview-2889332387
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We can still build dprint with current `buildRustPackage` even after upstream bumped to 1.87 https://github.com/dprint/dprint/commit/024ae1989afb0631d9887818e9634aeab08f628a#diff-2b1bde2cf3a858b7bf7424cb8bcbf01f35b94dc80b925d9432cbab3319ca9b4eR2

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413292`
Commit: `4456b2317fa43bbfbeb42c5cc0e9a80244ce85d4`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---
### `x86_64-darwin`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---
### `aarch64-darwin`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

Reviewed-by: kachick <kachick@users.noreply.github.com>
