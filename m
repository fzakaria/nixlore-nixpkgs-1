From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.password-strength: init at 0.0.3
Date: Fri, 11 Jul 2025 02:46:06 +0000
Message-ID: <423477.c3060129362@nixpkgs.nixlore.dev>
In-Reply-To: <423477@nixpkgs.nixlore.dev>
References: <423477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423477#issuecomment-3060129362
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423477`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16210541742

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423477-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/baxx0183nibc9fabzpwpwjiqqb3mhchj-python3.12-password-strength-0.0.3 \
  /nix/store/i5n524svj0fdx322c850317ckp194b93-python3.12-password-strength-0.0.3-dist \
  /nix/store/zczkgl2lwy6i1mci92hnsjf2gb7mlwv6-python3.13-password-strength-0.0.3 \
  /nix/store/y2hhfvxsn1ihcinr3jc79y8zx8yvyrjm-python3.13-password-strength-0.0.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423477-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/sfd4vjsind0bxsmbwwhrhg2fyv0if9pv-python3.12-password-strength-0.0.3 \
  /nix/store/0i0cyf58jsndms87lrwln6v9c3h4dxbw-python3.12-password-strength-0.0.3-dist \
  /nix/store/ar5vd6i3yxvnkp6rqzkkm8cz2q0ha63l-python3.13-password-strength-0.0.3 \
  /nix/store/8pfwfpzmfzwjy2klb62bkq05zk476amw-python3.13-password-strength-0.0.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-423477-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2zsqlqjc6vjsyfgsrl1hsy52yclwkb0z-python3.12-password-strength-0.0.3 \
  /nix/store/6k0zsm66ar8z6mvby8mbczv0j88bc7ac-python3.12-password-strength-0.0.3-dist \
  /nix/store/g5j83kizn5shdwj253kz3bm27w13xv5w-python3.13-password-strength-0.0.3 \
  /nix/store/20k0nzhcwpajbq1j0svihi4c0xp69pid-python3.13-password-strength-0.0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-423477-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/zzzlninaam1i2qpaasxj34jyk75z28xd-python3.12-password-strength-0.0.3 \
  /nix/store/hr1zvwv5vczw0d1qgr6jxsggmglbrqid-python3.12-password-strength-0.0.3-dist \
  /nix/store/6xr0mp4hj4r3m5bvqblvvkn8ma56wify-python3.13-password-strength-0.0.3 \
  /nix/store/r6wmz1mry9yhjm0fpnhw8wcm725362z6-python3.13-password-strength-0.0.3-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.password-strength
- python312Packages.password-strength.dist
- python313Packages.password-strength
- python313Packages.password-strength.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.password-strength
- python312Packages.password-strength.dist
- python313Packages.password-strength
- python313Packages.password-strength.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.password-strength
- python312Packages.password-strength.dist
- python313Packages.password-strength
- python313Packages.password-strength.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.password-strength
- python312Packages.password-strength.dist
- python313Packages.password-strength
- python313Packages.password-strength.dist
