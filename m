From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamrs-pro: 2.40.0 -> 2.41.1
Date: Sat, 12 Jul 2025 03:02:59 +0000
Message-ID: <424494.c3064561205@nixpkgs.nixlore.dev>
In-Reply-To: <424494@nixpkgs.nixlore.dev>
References: <424494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424494#issuecomment-3064561205
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424494`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16233608797

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424494-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3s876zhqkvwlxmk6r8ksidgcblcvkqg4-hamrs-pro-2.41.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424494-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0zdnhpfzg7kahmhw8wf6n56y086xy20l-hamrs-pro-2.41.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-424494-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jf62vh1hc53b16ald5d5zg7yzwkwffhq-hamrs-pro-2.41.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-424494-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fzwgj4gq9sva4lxmw0f3dw08wcz6nbq0-hamrs-pro-2.41.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hamrs-pro
