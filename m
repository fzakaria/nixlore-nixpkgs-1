From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.80.3 -> 1.82.0
Date: Sun, 30 Mar 2025 21:18:08 +0000
Message-ID: <393600.c2764750254@nixpkgs.nixlore.dev>
In-Reply-To: <393600@nixpkgs.nixlore.dev>
References: <393600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393600#issuecomment-2764750254
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 393600`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/14159764764

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393600-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xfby70daac5lrbaggr54n2id2c4fqrb0-tailscale-gitops-pusher-1.82.0 \
  /nix/store/phywkgb93c50sm41qa28yc30gmh8kmbi-tailscale-nginx-auth-1.82.0 \
  /nix/store/k4zwqgk0kbaqy67ka8800001ysvwi09w-tailscale-1.82.0 \
  /nix/store/0jqhkbcba3y9837kp7kqa2vzp3g6g87m-tailscale-1.82.0-derper \
  /nix/store/kpbfr1brqaiqj5q2nspz861b17q74rj4-trayscale-0.14.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393600-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nkqnxna2agb2f2k4yy1qkfr0d3apan6c-tailscale-1.82.0 \
  /nix/store/m7xh1822rwmcqb4jyd7dgfz050iqmrd7-tailscale-gitops-pusher-1.82.0 \
  /nix/store/6c01v8kfid6clm4hws7qzj2fv93d4yhq-tailscale-nginx-auth-1.82.0 \
  /nix/store/dkh6v7a7jn3cm97rkw2z90k79by3jk9r-tailscale-1.82.0-derper \
  /nix/store/dwd247v923n7831lybll5bac7phmj8c5-trayscale-0.14.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393600-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9a09p9sxzcw4qgj74brdidk1fypcds4g-tailscale-gitops-pusher-1.82.0 \
  /nix/store/d1nv5hip9zqn55vaqmzjmrr0ipp8a45b-tailscale-nginx-auth-1.82.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393600-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/f8z3gq0q763cc94w4i2pgjiq89sypl1w-tailscale-1.82.0 \
  /nix/store/1xs5d5dp8q9ljb8ksl7i7qvkdyi3mw6s-tailscale-gitops-pusher-1.82.0 \
  /nix/store/1sp9c30n68kgcl766nx777xsfy4k1hwd-tailscale-nginx-auth-1.82.0 \
  /nix/store/i7kckhpqhss6sbar9lr0jjw0jhqcqm6r-tailscale-1.82.0-derper
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- tailscale
- tailscale-gitops-pusher
- tailscale-nginx-auth
- tailscale.derper
- trayscale

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- tailscale
- tailscale-gitops-pusher
- tailscale-nginx-auth
- tailscale.derper
- trayscale

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- tailscale
- tailscale.derper

  :white_check_mark: 2 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- tailscale
- tailscale-gitops-pusher
- tailscale-nginx-auth
- tailscale.derper
