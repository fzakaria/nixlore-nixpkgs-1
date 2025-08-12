From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.46.5 -> 0.49.2
Date: Tue, 12 Aug 2025 17:51:01 +0000
Message-ID: <411491.c3180393516@nixpkgs.nixlore.dev>
In-Reply-To: <411491@nixpkgs.nixlore.dev>
References: <411491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411491#issuecomment-3180393516
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411491`

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/16916425471

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411491-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/c6cacm4a4mlsh1q2446yyv8irr4jqrcd-anytype-heart-0.42.3 \
  /nix/store/3g8p3fqyqbk79f4sv42dcxgh0qjn4iai-anytype-0.48.0 \
  /nix/store/azn9jzkbjilhp9d5w94chqlphy4zj67w-tantivy-go-1.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411491-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/vnisxdkdgmj8wv2533p6v78qqc8hgf75-anytype-0.48.0 \
  /nix/store/62crrgnjqp46mdxn2mc0raa6g55ax1m0-anytype-heart-0.42.3 \
  /nix/store/pmln8m0p4hwg15isdvnag9wxj3d698ps-tantivy-go-1.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411491-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/z866gr8wk2jr9fwa28qiw8a95sa1p688-tantivy-go-1.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411491-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/ggbj53314nzlnqvbdb8a2cxpj84bns64-tantivy-go-1.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- anytype
- anytype-heart
- tantivy-go

---
### `aarch64-linux`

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
