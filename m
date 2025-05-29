From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versitygw: 1.0.13 -> 1.0.14
Date: Thu, 29 May 2025 01:59:16 +0000
Message-ID: <411930.c2918013723@nixpkgs.nixlore.dev>
In-Reply-To: <411930@nixpkgs.nixlore.dev>
References: <411930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411930#issuecomment-2918013723
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411930`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15314472037

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411930-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cifvzlr4xaff6j0jis2vmrk4bax5jd8d-versitygw-1.0.14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411930-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d9kmv0m8jlv8nnca9fcfplcgbzvlmacp-versitygw-1.0.14
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411930-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/liy2hriphmfqmc1kxfx8h2snk5c08kc4-versitygw-1.0.14
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411930-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wxzph9fcjcnzd3nz3bkgwpi01vlidybh-versitygw-1.0.14
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- versitygw

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- versitygw

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- versitygw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- versitygw
