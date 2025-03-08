From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ultralytics: init at 8.3.85
Date: Sat, 08 Mar 2025 16:21:01 +0000
Message-ID: <388227.c2708377808@nixpkgs.nixlore.dev>
In-Reply-To: <388227@nixpkgs.nixlore.dev>
References: <388227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388227#issuecomment-2708377808
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388227`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/13739322896

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388227-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fv3bwcbb105n55wz32ng6jar434jf144-python3.12-ultralytics-thop-2.0.14 \
  /nix/store/m49qp1qi559fg3ck76i04p25gnkkdivb-python3.12-ultralytics-thop-2.0.14-dist \
  /nix/store/whlp7zjrpvvk2jgqi5f0xa6bmj5jphjp-python3.12-ultralytics-8.3.85 \
  /nix/store/phl86m7whk2481yrs0by2za6slpxzrx9-python3.12-ultralytics-8.3.85-dist \
  /nix/store/h1qjd1bs4hh56fvfz0yfbcvbl0zygv5j-python3.13-ultralytics-thop-2.0.14 \
  /nix/store/0xgk54zn62s5f84g00xxbfx35i0hvydv-python3.13-ultralytics-thop-2.0.14-dist \
  /nix/store/0z5j92g12d0z4mgz2nw2q2nz3ndnvixs-python3.13-ultralytics-8.3.85 \
  /nix/store/xhviiigq5wx58vazaa9psk7qzvhdggsg-python3.13-ultralytics-8.3.85-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388227-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0gk8i59895aml26zx14fmjv9cyghxis1-python3.12-ultralytics-thop-2.0.14 \
  /nix/store/x135a4fgld1ms58q5gpp12j6a7rf8sw8-python3.12-ultralytics-thop-2.0.14-dist \
  /nix/store/p7c46nn1yqmp4ckspk484xsw0jmh3qdc-python3.13-ultralytics-thop-2.0.14 \
  /nix/store/4kib9lmghv0wlnqmqgb6x1i7986i1vg0-python3.13-ultralytics-thop-2.0.14-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388227-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/f0d10kzgnr9xy1vv96pwyh36al2492lc-python3.12-ultralytics-thop-2.0.14 \
  /nix/store/mv7ffvdrv9z24psrqf7blzsav2fpr21k-python3.12-ultralytics-thop-2.0.14-dist \
  /nix/store/2m6vpjgadhl9qqm8363lvl1sb6ddyjjx-python3.13-ultralytics-thop-2.0.14 \
  /nix/store/qzkxdrz488gpikc58pvbyjykcfbdr1vd-python3.13-ultralytics-thop-2.0.14-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388227-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/75i87klflbm6nsx5lb7aiagr0h3v1qbl-python3.12-ultralytics-thop-2.0.14 \
  /nix/store/fpln9qc08iwfjdici4nlznf5hvx5jb1s-python3.12-ultralytics-thop-2.0.14-dist \
  /nix/store/qkhnsgxkmv5daz0da5c1g696b37ahx8v-python3.13-ultralytics-thop-2.0.14 \
  /nix/store/amalz5xpbabmgmqv4cwhd2hc2qc6q2vx-python3.13-ultralytics-thop-2.0.14-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.ultralytics
- python312Packages.ultralytics-thop
- python312Packages.ultralytics-thop.dist
- python312Packages.ultralytics.dist
- python313Packages.ultralytics
- python313Packages.ultralytics-thop
- python313Packages.ultralytics-thop.dist
- python313Packages.ultralytics.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist

  :white_check_mark: 4 packages built:

- python312Packages.ultralytics-thop
- python312Packages.ultralytics-thop.dist
- python313Packages.ultralytics-thop
- python313Packages.ultralytics-thop.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist

  :white_check_mark: 4 packages built:

- python312Packages.ultralytics-thop
- python312Packages.ultralytics-thop.dist
- python313Packages.ultralytics-thop
- python313Packages.ultralytics-thop.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist

  :white_check_mark: 4 packages built:

- python312Packages.ultralytics-thop
- python312Packages.ultralytics-thop.dist
- python313Packages.ultralytics-thop
- python313Packages.ultralytics-thop.dist
