From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: Include libdxil.so and dxv
Date: Sat, 17 May 2025 17:21:15 +0000
Message-ID: <408014.c2888501552@nixpkgs.nixlore.dev>
In-Reply-To: <408014@nixpkgs.nixlore.dev>
References: <408014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408014#issuecomment-2888501552
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 408014`

Logs: https://github.com/FedericoSchonborn/nixpkgs-review-gha/actions/runs/15086540222

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-408014-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/02ils4nk5plimasvvcd8763ac7lrz86h-amdvlk-2025.Q1.3 \
  /nix/store/yyz5g2ircrq21n2pqx4jc3jn4j2wsjd4-directx-shader-compiler-1.8.2502 \
  /nix/store/5zc58gy00043ks2fjs9sv9cgi16vkmkj-directx-shader-compiler-1.8.2502-dev \
  /nix/store/75i5k08rb35dz2vhlqd75g0l7229wxvv-hyperspeedcube-1.0.12 \
  /nix/store/qj9972m6imfvk933bw32lfbdfjr6akri-rbdoom-3-bfg-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-408014-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/knzayj5wp9pflmgmymfq0kz3p41sz5nr-directx-shader-compiler-1.8.2502 \
  /nix/store/di1vxi64yxjcklgghz040apbvxf716vv-directx-shader-compiler-1.8.2502-dev \
  /nix/store/fcjz5x98503nj9g4wvsxc4ya897z8ykx-rbdoom-3-bfg-1.5.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-408014-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/lbc98waf7vdmq9s7jylhlkcq8r8hbyiq-directx-shader-compiler-1.8.2502 \
  /nix/store/bbcdzjz3h1k9946kn5p70x37m0vcxmgl-directx-shader-compiler-1.8.2502-dev \
  /nix/store/h9bfbfjf99cxwxvzpwxzj0d2gax8aghx-rbdoom-3-bfg-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-408014-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/gscd5hcqn9j56kf7jqnrrqpdjav1gp5a-directx-shader-compiler-1.8.2502 \
  /nix/store/xr3si73mkbgyllz64iav51lvg6ny7bkf-directx-shader-compiler-1.8.2502-dev \
  /nix/store/1adylpk86q87qvd7rvlr6qzkplxdrc71-rbdoom-3-bfg-1.5.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 5 packages built:

- amdvlk
- directx-shader-compiler
- directx-shader-compiler.dev
- hyperspeedcube
- rbdoom-3-bfg

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- directx-shader-compiler
- directx-shader-compiler.dev
- rbdoom-3-bfg

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- directx-shader-compiler
- directx-shader-compiler.dev
- rbdoom-3-bfg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- directx-shader-compiler
- directx-shader-compiler.dev
- rbdoom-3-bfg
