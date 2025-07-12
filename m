From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update smtml and owi, remove unneeded deps for owi
Date: Sat, 12 Jul 2025 13:31:56 +0000
Message-ID: <423496.c3065442067@nixpkgs.nixlore.dev>
In-Reply-To: <423496@nixpkgs.nixlore.dev>
References: <423496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423496#issuecomment-3065442067
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423496`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16238214742

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423496-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/c8qh2x8vslm8ayhy2sijwhvzhmr598l9-ocaml5.2.1-owi-0.2-unstable-2025-07-08
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423496-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0jiv85x3vxnrjimdz8gsndij31x6ib0z-ocaml5.2.1-owi-0.2-unstable-2025-07-08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- owi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- owi

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- owi

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- owi
