From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-zsh: init at 0.5.0
Date: Wed, 29 Oct 2025 00:00:35 +0000
Message-ID: <411843.c3459069938@nixpkgs.nixlore.dev>
In-Reply-To: <411843@nixpkgs.nixlore.dev>
References: <411843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411843#issuecomment-3459069938
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411843`
Commit: [`7f4898f2dc77e4d39360a75af7c3a4a7b476f0aa`](https://github.com/NixOS/nixpkgs/commit/7f4898f2dc77e4d39360a75af7c3a4a7b476f0aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f4898f2dc77e4d39360a75af7c3a4a7b476f0aa..pull/411843/head))
Merge: [`0fd0a464cf1f731a788994013751a17dc621a445`](https://github.com/NixOS/nixpkgs/commit/0fd0a464cf1f731a788994013751a17dc621a445)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/18892548958

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411843-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/1b1ii2vw65j99wx95i803kyhzmv2bqlx-python3.12-colcon-zsh-0.5.0 \
  /nix/store/lrv1mqn99792qzhxx4x030glpiyzy9sd-python3.12-colcon-zsh-0.5.0-dist \
  /nix/store/96p8jf0b6yjw716j20v3bf4rq609n73f-python3.13-colcon-zsh-0.5.0 \
  /nix/store/90x9z735crkxs6nhhays0hlib6828cc1-python3.13-colcon-zsh-0.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411843-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/3i6w3k6g1zxjci5ll426yxjlf67nrn0q-python3.12-colcon-zsh-0.5.0 \
  /nix/store/rqwacij1yyy3gxm9018k7if3ndkyj5rg-python3.12-colcon-zsh-0.5.0-dist \
  /nix/store/q6p61dyilgvim7kninrrgfmsmn575y9y-python3.13-colcon-zsh-0.5.0 \
  /nix/store/fy5s6g6n256jimclsx02nzh9i2jybndh-python3.13-colcon-zsh-0.5.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411843-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/nl10g1dnbfwwvsfvqzhamivgjwda7ybm-python3.12-colcon-zsh-0.5.0 \
  /nix/store/f48xc3q3cv5czn423dp7xmp7jgmqd0v2-python3.12-colcon-zsh-0.5.0-dist \
  /nix/store/sp68jxkx7nzd0s2ci3p2a146fq0ldlm0-python3.13-colcon-zsh-0.5.0 \
  /nix/store/zgqfdgpnqd9ja9y8a5dp5gli3pwcsr9k-python3.13-colcon-zsh-0.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411843-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/yb8pg3z6rq4bvmjdiybbpwgc1chx60rv-python3.12-colcon-zsh-0.5.0 \
  /nix/store/ml5248g8h97m71ysknrllx7a6s70vcyj-python3.12-colcon-zsh-0.5.0-dist \
  /nix/store/k6qs1avk6k8wmwzb6np9c6sb5v7s3pwp-python3.13-colcon-zsh-0.5.0 \
  /nix/store/am5pwybawpksaq2j10hyfjvf44wqv8c7-python3.13-colcon-zsh-0.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-zsh
- python312Packages.colcon-zsh.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-zsh
- python312Packages.colcon-zsh.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-zsh
- python312Packages.colcon-zsh.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-zsh
- python312Packages.colcon-zsh.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist
