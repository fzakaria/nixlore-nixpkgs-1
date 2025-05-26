From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.147.3 -> 0.147.5
Date: Mon, 26 May 2025 10:48:58 +0000
Message-ID: <410729.c2909290230@nixpkgs.nixlore.dev>
In-Reply-To: <410729@nixpkgs.nixlore.dev>
References: <410729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410729#issuecomment-2909290230
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410729`

Logs: https://github.com/FedericoSchonborn/nixpkgs-review-gha/actions/runs/15251684723

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410729-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/35bd3jb0z6hv2qll1h8j71zg11a1ks0x-hugo-0.147.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410729-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/yamrmz7fdqz3p708ga0kgp0s6pdnxih4-hugo-0.147.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410729-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/l64hby50szdw3vqfa4w6vszsabzb9xla-hugo-0.147.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410729-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/hn2qwglm8bz7fzr180z56wsf2c0i1i5i-hugo-0.147.5
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- hugo

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- hugo

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hugo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hugo
