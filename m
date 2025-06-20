From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slipshow: init at 0.2.0
Date: Fri, 20 Jun 2025 15:08:36 +0000
Message-ID: <417039.c2991971054@nixpkgs.nixlore.dev>
In-Reply-To: <417039@nixpkgs.nixlore.dev>
References: <417039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417039#issuecomment-2991971054
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417039`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15781848877

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-417039-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/z8nqds4fjcxphv0a8vxhp145xd74kkvf-ocaml5.3.0-slipshow-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-417039-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/c3dana63v5s76rb9pk6f998ywsq7k63n-ocaml5.3.0-slipshow-0.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-417039-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jygzp4jy30pmxryghdpawa206420xdn0-ocaml5.3.0-slipshow-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-417039-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9jir2kqvda8sa0xxl1mrcxxavhcv308w-ocaml5.3.0-slipshow-0.2.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- slipshow

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- slipshow

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slipshow

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slipshow
