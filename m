From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.miniupnpc: 2.3.2 -> 2.3.3
Date: Thu, 29 May 2025 01:50:22 +0000
Message-ID: <411909.c2918001911@nixpkgs.nixlore.dev>
In-Reply-To: <411909@nixpkgs.nixlore.dev>
References: <411909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411909#issuecomment-2918001911
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411909`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15314367379

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411909-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/hz70p8czimzv9pbgmvbdrn4xs3x2hs6v-python3.12-miniupnpc-2.3.3 \
  /nix/store/67rjr0srg57jsrgmdlmrzy4lv19i658d-python3.12-miniupnpc-2.3.3-dist \
  /nix/store/7w3y1as3by69avbg6ya8qwrfqjrh6qkv-python3.13-miniupnpc-2.3.3 \
  /nix/store/khw7zjjn8i8asyvz45dcm2k08hvv3xxq-python3.13-miniupnpc-2.3.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411909-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ymff4jb0mylia1kdmnl8q4bz3hpp089g-python3.12-miniupnpc-2.3.3 \
  /nix/store/0cpg5lkynxv1iprzp9w9h9a7ljbkhama-python3.12-miniupnpc-2.3.3-dist \
  /nix/store/4dm1wkddv5g1w27rm5s01xlp70q98j45-python3.13-miniupnpc-2.3.3 \
  /nix/store/f2ycvg6jrd1y8jiw74rnx0vwrr403myy-python3.13-miniupnpc-2.3.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411909-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jvyfd4b7sp9fshymg6fc1n3l3q0wkixd-python3.12-miniupnpc-2.3.3 \
  /nix/store/mr1b2in5k90xs05a96z3xq8fy6g6s46g-python3.12-miniupnpc-2.3.3-dist \
  /nix/store/2vdd461gl97vhgz6nlzzx6hr3kvq3554-python3.13-miniupnpc-2.3.3 \
  /nix/store/vv7272vjmsqlv42zsa5wqdxvaq0bmq6s-python3.13-miniupnpc-2.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411909-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6mmwiqrpmgfcxm406wkxr39yl42cw0n7-python3.12-miniupnpc-2.3.3 \
  /nix/store/zi968y4m148mg08a85j37sqv2hi871vz-python3.12-miniupnpc-2.3.3-dist \
  /nix/store/an4y7wfi442655bmcqss7sdif23bz1x3-python3.13-miniupnpc-2.3.3 \
  /nix/store/kz8dn6zpha0vymzqahqz2qg4ni2rrqg3-python3.13-miniupnpc-2.3.3-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.miniupnpc
- python312Packages.miniupnpc.dist
- python313Packages.miniupnpc
- python313Packages.miniupnpc.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.miniupnpc
- python312Packages.miniupnpc.dist
- python313Packages.miniupnpc
- python313Packages.miniupnpc.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.miniupnpc
- python312Packages.miniupnpc.dist
- python313Packages.miniupnpc
- python313Packages.miniupnpc.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.miniupnpc
- python312Packages.miniupnpc.dist
- python313Packages.miniupnpc
- python313Packages.miniupnpc.dist
