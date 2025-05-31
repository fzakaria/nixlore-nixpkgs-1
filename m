From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yetris: fix compilation on aarch64-linux
Date: Sat, 31 May 2025 04:08:52 +0000
Message-ID: <412563.c2924205505@nixpkgs.nixlore.dev>
In-Reply-To: <412563@nixpkgs.nixlore.dev>
References: <412563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412563#issuecomment-2924205505
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412563`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15359931376

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412563-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qp01cdqmjqscaxk3z2hjq3l7hznv4nmm-yetris-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412563-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/72g0x84mrxjzdigrvkag6bmfbyswrh0w-yetris-2.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412563-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/8jdqzdw6n3g33s4471l871zdq64sak7f-yetris-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412563-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nqf0qy23zf9n6nm962kbc3x34rvh49rk-yetris-2.3.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- yetris

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- yetris

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yetris

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yetris
