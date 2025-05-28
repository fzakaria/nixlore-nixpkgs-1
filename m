From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-check-deps: init at 0-unstable-2025-04-09
Date: Wed, 28 May 2025 20:47:56 +0000
Message-ID: <411584.c2917574446@nixpkgs.nixlore.dev>
In-Reply-To: <411584@nixpkgs.nixlore.dev>
References: <411584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411584#issuecomment-2917574446
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411584`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15310049028

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411584-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/zhbxpdjp1krp0qs89dwrxjab5rbj628i-nix-check-deps-0-unstable-2025-04-09
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411584-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ccyxds3044b6a0y1mr5l1kard2n9y0zp-nix-check-deps-0-unstable-2025-04-09
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411584-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s467zif2hzb6x729h00bmihs1lv89vnr-nix-check-deps-0-unstable-2025-04-09
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411584-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2r4r8g10ms7sc8w243w7ppalk0j1a44x-nix-check-deps-0-unstable-2025-04-09
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- nix-check-deps

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- nix-check-deps

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nix-check-deps

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nix-check-deps
