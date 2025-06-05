From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] style50: init at 2.10.4
Date: Thu, 05 Jun 2025 17:31:22 +0000
Message-ID: <412428.c2945398782@nixpkgs.nixlore.dev>
In-Reply-To: <412428@nixpkgs.nixlore.dev>
References: <412428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412428#issuecomment-2945398782
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412428`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15473442912

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412428-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/w7h8r07p83i8d0pl4jssy7lc9v869im9-style50-2.10.4 \
  /nix/store/zw49dgsc4n5d0jrpm9pvjvy9zzy3p8vh-style50-2.10.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412428-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/p8x8rq7hr60il4m3v4rx060dc3kr6dg6-style50-2.10.4 \
  /nix/store/sr76nrbd51aq1yk7x0rr8cdwmz1k2c1z-style50-2.10.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412428-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cg58lkq7smmgck7r79n5xgbicgzw42dm-style50-2.10.4 \
  /nix/store/p8n89vl7mch007b17w1w0w01c38z9fc9-style50-2.10.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412428-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1n5l1vk90n3mfjczsmicag19cmi0arb5-style50-2.10.4 \
  /nix/store/hy9z0hxi1ga092874rn6l1jpq7blcimv-style50-2.10.4-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- style50
- style50.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- style50
- style50.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- style50
- style50.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- style50
- style50.dist
