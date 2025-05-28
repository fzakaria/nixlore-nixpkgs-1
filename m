From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] render50: init at 9.2.7
Date: Wed, 28 May 2025 20:45:35 +0000
Message-ID: <411292.c2917569081@nixpkgs.nixlore.dev>
In-Reply-To: <411292@nixpkgs.nixlore.dev>
References: <411292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411292#issuecomment-2917569081
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411292`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15310047882

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411292-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y70m96b1238jwkns4qk229xipzk6amy4-render50-9.2.8 \
  /nix/store/bx122as1n1cr5p2kygvczc13dk447g5s-render50-9.2.8-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411292-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4q9232753588x75akvaf57fwzf613dhh-render50-9.2.8 \
  /nix/store/hpm0nsjlri7wmnwfv0pfaa9m5hl8pbz9-render50-9.2.8-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- render50
- render50.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- render50
- render50.dist

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- render50
- render50.dist

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- render50
- render50.dist
