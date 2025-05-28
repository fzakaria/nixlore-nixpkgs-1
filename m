From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nom: 2.8.0 -> 2.8.1
Date: Wed, 28 May 2025 01:52:21 +0000
Message-ID: <411555.c2914642267@nixpkgs.nixlore.dev>
In-Reply-To: <411555@nixpkgs.nixlore.dev>
References: <411555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411555#issuecomment-2914642267
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411555`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15289500204

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411555-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/n4jh8s9pf71gswkp7x1jm3bypdhyxrcy-nom-2.8.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411555-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/hzz4532adzbx4876c94yhcm0rzapl4h8-nom-2.8.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411555-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/zfijc0xz5z5gz0gzf861nh3dldz97656-nom-2.8.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411555-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s7l35rajgqfpvrdi1nvdiz3qg650dkvc-nom-2.8.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- nom

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- nom

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nom

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nom
