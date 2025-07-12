From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.147.9 -> 0.148.1
Date: Sat, 12 Jul 2025 15:46:34 +0000
Message-ID: <424628.c3065713000@nixpkgs.nixlore.dev>
In-Reply-To: <424628@nixpkgs.nixlore.dev>
References: <424628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424628#issuecomment-3065713000
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424628`

Logs: https://github.com/FedericoSchonborn/nixpkgs-review-gha/actions/runs/16239453197

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424628-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/fix6hhbnis7hg8xmz3jwjj3h48vma83y-hugo-0.148.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424628-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/8fin54dbmmmnv5rgvjs195fhva3skpnl-hugo-0.148.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-424628-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/7ra2dcxp9l5xfs70hficc81crx0kp8rn-hugo-0.148.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-424628-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/hcmyixklgallq45608xfgcbg6ha82d2i-hugo-0.148.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hugo

---
### `aarch64-linux`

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
