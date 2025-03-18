From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs: add darwin support
Date: Tue, 18 Mar 2025 19:55:26 +0000
Message-ID: <390502.c2734552718@nixpkgs.nixlore.dev>
In-Reply-To: <390502@nixpkgs.nixlore.dev>
References: <390502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390502#issuecomment-2734552718
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390502`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/13932198469

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390502-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6pnh3fr1skggvjk8d4y583005n0z8hkc-hamrs-1.0.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390502-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/diw9j5n6qd60ffqr201q1adw4dj6fm93-hamrs-1.0.7
```
---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- hamrs

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- hamrs
