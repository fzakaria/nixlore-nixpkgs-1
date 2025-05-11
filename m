From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensurge: init at 0.6.1.2, surgescript: init at 0.6.1
Date: Sun, 11 May 2025 16:37:49 +0000
Message-ID: <399784.c2869971190@nixpkgs.nixlore.dev>
In-Reply-To: <399784@nixpkgs.nixlore.dev>
References: <399784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399784#issuecomment-2869971190
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 399784`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/14957685011

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-399784-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/j2xarcq5w4k5wb8lqvf32b20awny9496-opensurge-0.6.1.2 \
  /nix/store/ml5kc2qyd8zcxfhpc9p41i27jx02hs57-surgescript-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-399784-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/bxkpcz7ppmksrcbn9rig2hmr41mvvf4n-opensurge-0.6.1.2 \
  /nix/store/fhrcxvjg3zsc8d6ybf2i2nr1azzgygya-surgescript-0.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-399784-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7pv341h2nxbsd9gmh3s36ss4ba5rh7ck-opensurge-0.6.1.2 \
  /nix/store/7vrd4n70bygrglz12npfbblbyampbq4b-surgescript-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-399784-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wk9j1ksgvzidk7iga23d74zqyxr3pkl3-opensurge-0.6.1.2 \
  /nix/store/znhg9rnmzjy2xif88accjb24l6dybbyy-surgescript-0.6.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- opensurge
- surgescript

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- opensurge
- surgescript

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- opensurge
- surgescript

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- opensurge
- surgescript
