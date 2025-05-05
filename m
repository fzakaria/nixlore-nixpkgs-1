From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygeocodio: fix darwin build for ZHF
Date: Mon, 05 May 2025 03:07:23 +0000
Message-ID: <404261.c2849798085@nixpkgs.nixlore.dev>
In-Reply-To: <404261@nixpkgs.nixlore.dev>
References: <404261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404261#issuecomment-2849798085
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404261`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/14828188499

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404261-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vc0j3bwafqds0p761rvh6xawhyxbvbjy-python3.12-pygeocodio-1.4.0 \
  /nix/store/w0prbjq8acszqj5spnllzhkhm8mbqcd4-python3.12-pygeocodio-1.4.0-dist \
  /nix/store/prfy7zdzlap55sqmrvv74p5bj3a2c035-python3.13-pygeocodio-1.4.0 \
  /nix/store/9bcfsc6y2fw3zwm1nk4q9akk3nlf7pgx-python3.13-pygeocodio-1.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404261-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7n5ybmpwiwavwjhx2prh6wyv1l545rc0-python3.12-pygeocodio-1.4.0 \
  /nix/store/r8albfnk4fp48i7n4x7524w4rpxcjzaw-python3.12-pygeocodio-1.4.0-dist \
  /nix/store/4mr3ngcalh5hkx280bpixryxdccp7nk1-python3.13-pygeocodio-1.4.0 \
  /nix/store/xkyrq9r80cfcq76ry7vqgphzn4zc954v-python3.13-pygeocodio-1.4.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-404261-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fnz0xr7fi4li1wp1q2iiakync5rzv2g9-python3.12-pygeocodio-1.4.0 \
  /nix/store/bl2y7bwqixdygybh4r9s7fw0yrbs5njk-python3.12-pygeocodio-1.4.0-dist \
  /nix/store/m8n54v7ywrc8av5qnwwy4xb50lh4vv7y-python3.13-pygeocodio-1.4.0 \
  /nix/store/idhxcbg0h0rx3rc6flgazx6dir5mqwai-python3.13-pygeocodio-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-404261-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/knjc46996y4b30vcsnljvdd5k3h8icb1-python3.12-pygeocodio-1.4.0 \
  /nix/store/w8a1bgkmi46k9zj7qsahljzsmij5ylnl-python3.12-pygeocodio-1.4.0-dist \
  /nix/store/yqf9hmykrgk4gm5mf7wmizl6yrjbg5rv-python3.13-pygeocodio-1.4.0 \
  /nix/store/74qab803x9riww8nnqbk5dzsx8gmyk05-python3.13-pygeocodio-1.4.0-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pygeocodio
- python312Packages.pygeocodio.dist
- python313Packages.pygeocodio
- python313Packages.pygeocodio.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pygeocodio
- python312Packages.pygeocodio.dist
- python313Packages.pygeocodio
- python313Packages.pygeocodio.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pygeocodio
- python312Packages.pygeocodio.dist
- python313Packages.pygeocodio
- python313Packages.pygeocodio.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pygeocodio
- python312Packages.pygeocodio.dist
- python313Packages.pygeocodio
- python313Packages.pygeocodio.dist
