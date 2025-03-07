From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.karney: init at 1.0.10
Date: Fri, 07 Mar 2025 23:51:02 +0000
Message-ID: <385993.c2707740856@nixpkgs.nixlore.dev>
In-Reply-To: <385993@nixpkgs.nixlore.dev>
References: <385993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385993#issuecomment-2707740856
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 385993`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/13731367839

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-385993-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1jxkq5q15xnbkq5d66i5hpx3ycw2lg4s-python3.12-karney-1.0.10 \
  /nix/store/f6m4vy3ysx0f77ks1g8l831y1m228h49-python3.12-karney-1.0.10-dist \
  /nix/store/yhx9hpyx3wmywnmhgd3pn8cjggaig9y3-python3.13-karney-1.0.10 \
  /nix/store/y93y9bjpw70b1kvl5r1793l14draa9vs-python3.13-karney-1.0.10-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-385993-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/k2r3mwi11vifjnkh45mgm3bz6xi9is1c-python3.12-karney-1.0.10 \
  /nix/store/zrrl8gcza9x8l60hwfbf57iak3brp8z2-python3.12-karney-1.0.10-dist \
  /nix/store/2f7p6k4ajn349dixq2zdm8i3g42spbxl-python3.13-karney-1.0.10 \
  /nix/store/wnl7pf2nsi408s38wnn16nri2d2rmjmg-python3.13-karney-1.0.10-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-385993-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qlipil9i8qijsjd33q4ibb9d912pfgim-python3.12-karney-1.0.10 \
  /nix/store/7ak53kc25jhm9lvxwsw72j3hfw4khpzx-python3.12-karney-1.0.10-dist \
  /nix/store/wiys4b7npqwdyffdfpflj82hxhh8a8sm-python3.13-karney-1.0.10 \
  /nix/store/w1ipqf900hwyb5inh63gk4wlylin7372-python3.13-karney-1.0.10-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-385993-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/8dhdgd6j0fl9ff486kb825b3zipll1f0-python3.12-karney-1.0.10 \
  /nix/store/lkwaw6pn51vkaqrgnz0f4sd8qv1iga2k-python3.12-karney-1.0.10-dist \
  /nix/store/7414avaa4lxn68qqzcmx22dknqri9cdi-python3.13-karney-1.0.10 \
  /nix/store/vx8rc3m7wrmn5gslf8yr3zfl25gzjazq-python3.13-karney-1.0.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.karney
- python312Packages.karney.dist
- python313Packages.karney
- python313Packages.karney.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.karney
- python312Packages.karney.dist
- python313Packages.karney
- python313Packages.karney.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.karney
- python312Packages.karney.dist
- python313Packages.karney
- python313Packages.karney.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.karney
- python312Packages.karney.dist
- python313Packages.karney
- python313Packages.karney.dist
