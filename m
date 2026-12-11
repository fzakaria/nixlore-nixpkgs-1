From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] enlightenment.{ecrire,enlightenment,ephoto,terminology}: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 21:17:18 +0000
Message-ID: <600717.c7635228275@nixpkgs.nixlore.dev>
In-Reply-To: <600717@nixpkgs.nixlore.dev>
References: <600717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600717#issuecomment-7635228275
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600717`
Commit: [`9384da59c58d63e5d8c6a11ad78fb41807cc9ba9`](https://github.com/NixOS/nixpkgs/commit/9384da59c58d63e5d8c6a11ad78fb41807cc9ba9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9384da59c58d63e5d8c6a11ad78fb41807cc9ba9..pull/600717/head))
Merge: [`56f7581d45b6dc67fefa59c67abb02d557d20782`](https://github.com/NixOS/nixpkgs/commit/56f7581d45b6dc67fefa59c67abb02d557d20782)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48793631925/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y88hlzwqm6b4s3fzdhxkzyc5qawrn6pd-enlightenment-0.27.1 \
  /nix/store/59zkhp56rk557z7lvngx1gjyr8vx5lp5-terminology-1.14.0 \
  /nix/store/4n7pkc0n3f0jdg400amj40myfb9vjlsz-ecrire-0.2.0 \
  /nix/store/xpxrg7dw403pb43dkdc6l8hd6pri0wp7-ephoto-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1nxkadbv0ils1pxw82nvkj0vh3qflpm5-enlightenment-0.27.1 \
  /nix/store/kpvl34w3970yf2s7xiaifrijpq5rihrm-ecrire-0.2.0 \
  /nix/store/ldbld8hwcj4l786f4yqbpw4r4zgdri32-ephoto-1.6.0 \
  /nix/store/rl794xbx61s9v7mzmbmgqrkg2b3f1yy8-terminology-1.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- enlightenment.ecrire
- enlightenment.terminology
- enlightenment.ephoto
- enlightenment.enlightenment

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- enlightenment.ephoto
- enlightenment.terminology
- enlightenment.ecrire
- enlightenment.enlightenment
