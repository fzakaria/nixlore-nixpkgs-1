From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.46.5 -> 0.49.2
Date: Sun, 22 Jun 2025 16:16:06 +0000
Message-ID: <411491.c2994299052@nixpkgs.nixlore.dev>
In-Reply-To: <411491@nixpkgs.nixlore.dev>
References: <411491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411491#issuecomment-2994299052
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411491`

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/15808431923

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411491-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/9vgvxsxvyz1akyz9x5wb8qyik06scbb3-anytype-heart-0.41.1 \
  /nix/store/z95sjq428b9d1nb6mqbkyg3b134aqzlr-anytype-0.47.3 \
  /nix/store/v0cdvpfqxn9h04zyfdrcb6m1f76lddwp-tantivy-go-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411491-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/wndkvfhxwklpf5kvskrjj8pg1pnjvj7y-anytype-0.47.3 \
  /nix/store/10ywcqb9l5h2a7qigk41my6v3zdd2zah-anytype-heart-0.41.1 \
  /nix/store/cs27lygyckqjky3nvcgvnl9kbpyjq995-tantivy-go-1.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411491-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4rsk24d437v5cd5fkjc644l6zw3yks2s-tantivy-go-1.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411491-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/gl12wfba9bawgszplzffzscgpj5cp0y7-tantivy-go-1.0.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- anytype
- anytype-heart
- tantivy-go

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- anytype
- anytype-heart
- tantivy-go

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- anytype
- anytype-heart

  :white_check_mark: 1 package built:

- tantivy-go

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- anytype
- anytype-heart

  :white_check_mark: 1 package built:

- tantivy-go
