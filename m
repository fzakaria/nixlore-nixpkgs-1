From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atanks, blobby, bloodspilot-client, crrcsim and 6 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:00:59 +0000
Message-ID: <600992.c7645907355@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992#issuecomment-7645907355
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600992`
Commit: [`dbafcc94fb20ab133931ac91d4c27197b47656ff`](https://github.com/NixOS/nixpkgs/commit/dbafcc94fb20ab133931ac91d4c27197b47656ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbafcc94fb20ab133931ac91d4c27197b47656ff..pull/600992/head))
Merge: [`788038df64a78615a7c797e5f0bf35ff699a43b4`](https://github.com/NixOS/nixpkgs/commit/788038df64a78615a7c797e5f0bf35ff699a43b4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48871287523/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0z0dicfhkch08yiw6kj9j8k0iy8g7fbl-crrcsim-0.9.13 \
  /nix/store/158c4ynx1zbyj92khqjil589220q5lvm-xboard-4.9.1-unstable-2026-08-03 \
  /nix/store/12qi9kgpczfps98m7b7nfx9y1k5yy1xr-love-0.10.2 \
  /nix/store/wcr0pag1dknnyzy6l2sci50dvvvj481h-atanks-6.6 \
  /nix/store/vwl6mg40is1dwbhvfzf4xz88nnaf11zi-gnuchess-6.3.0 \
  /nix/store/335vlqsic3paigkn4r7c2n2j439ql5v9-fish-fillets-ng-1.0.1 \
  /nix/store/rqcb68jr2kmiz6plyfkkjd69yy60b7d3-liquidwar5-5.6.6 \
  /nix/store/y5p73l0gd3qrjlykmdsz3b541p8w46z2-blobby-volley-1.1.1-unstable-2025-07-26 \
  /nix/store/824iza565pfyw1lcrlw3w98r1z4iblb1-bloodspilot-client-1.5.0 \
  /nix/store/amj75hlmw2ggrf5y3mq0c23mlpwvkxa8-xpilot-ng-4.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wicqic7r784rfh20a3z81jga56dayzx6-xpilot-ng-4.7.3 \
  /nix/store/kxq0bivk1vjcx6zgvwyjjqpqnk5ns6av-blobby-volley-1.1.1-unstable-2025-07-26 \
  /nix/store/4rzxk6ql8ppkn43nq3y14a7zqn64bfvn-fish-fillets-ng-1.0.1 \
  /nix/store/awhqgwvvs5c8dgzs1wa6i14rjd9yr2yy-xboard-4.9.1-unstable-2026-08-03 \
  /nix/store/xq970ks9cama2bjlilla20yy5r1wn8vz-atanks-6.6 \
  /nix/store/0p48zpr77ic4pi7w2p28bhjmckhyw0hl-love-0.10.2 \
  /nix/store/4lw77n8bashi2kfb7dbmp3jrrxwl61ia-gnuchess-6.3.0 \
  /nix/store/bb01f30p1vyp7gd7pdj27c30lklijxpp-liquidwar5-5.6.6 \
  /nix/store/ffpvxrdfrzzjqxf4dmzm3izz1ls0vnpv-bloodspilot-client-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1bvx9s1spbjxk1pzqn4mgylf3rrgzzay-gnuchess-6.3.0 \
  /nix/store/w1xx959sc99m741dwvvf8l8jjw6zq6va-xboard-4.9.1-unstable-2026-08-03
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- atanks
- blobby
- bloodspilot-client
- gnuchess
- liquidwar5
- crrcsim
- xboard
- xpilot-ng
- love_0_10
- fish-fillets-ng

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- atanks
- blobby
- gnuchess
- liquidwar5
- bloodspilot-client
- love_0_10
- xpilot-ng
- xboard
- fish-fillets-ng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gnuchess
- xboard
