From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ttkbootstrap: 2.0.1 -> 2.2.8
Date: Fri, 30 Oct 2026 21:17:18 +0000
Message-ID: <550000.c6533646794@nixpkgs.nixlore.dev>
In-Reply-To: <550000@nixpkgs.nixlore.dev>
References: <550000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550000#issuecomment-6533646794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030211718.ehBQoQRTFHGjblQJqODWnJBBv93qLA07AZxNogHUUGI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 550000`
Commit: [`bc2ef0f56487c21115ae504a017641dc76274ca8`](https://github.com/NixOS/nixpkgs/commit/bc2ef0f56487c21115ae504a017641dc76274ca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc2ef0f56487c21115ae504a017641dc76274ca8..pull/550000/head))
Merge: [`c784cf9581037d08cc585a234df6a11a5f3a6ad9`](https://github.com/NixOS/nixpkgs/commit/c784cf9581037d08cc585a234df6a11a5f3a6ad9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41129241808/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yfndi6a8bwprpim9csya1byrn7c55r9g-ausweiskopie-0.1.4 \
  /nix/store/zi7y2sqsdbga77bnvwaa0j1b3cnj36ql-python3.13-ttkbootstrap-2.2.6-dist \
  /nix/store/2fa879ygh4ichj5ryasmwzxpq1by0qii-python3.13-ttkbootstrap-2.2.6 \
  /nix/store/chrfkywnl19f91m414xp8sqzgqimqx9f-ausweiskopie-0.1.4-dist \
  /nix/store/69cs0qqgaw0rfvi1igmihc9p30l7gjin-python3.14-ttkbootstrap-2.2.6 \
  /nix/store/hn4ar062s65rf5j090lgk1s0vmkmhxgh-python3.14-ttkbootstrap-2.2.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jxh0fs33h6vgmsvrz85z5r5wca0gp57c-python3.14-ttkbootstrap-2.2.6 \
  /nix/store/1qswfmppx9n4yk1sav6b8giwgcdfd9mc-ausweiskopie-0.1.4 \
  /nix/store/xdj7686sn2p2wbrrzdxyl04xqhv9zh36-python3.14-ttkbootstrap-2.2.6-dist \
  /nix/store/9nm3zxmajj1y88v99w3hchj614r62yia-ausweiskopie-0.1.4-dist \
  /nix/store/pqrqp8ng7d1qxd44khk4hqsamg3c4jj1-python3.13-ttkbootstrap-2.2.6-dist \
  /nix/store/6cww695k8gr1vkp35n5s0q4426zm98r5-python3.13-ttkbootstrap-2.2.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzv7245643sihy5vmxr9vzvhk87p4ah7-ausweiskopie-0.1.4-dist \
  /nix/store/qpzbb1cmdhsn5ninc7rf5iwqwq5mh5ab-python3.13-ttkbootstrap-2.2.6 \
  /nix/store/9069crcwps25dwpxjcpk0wlvac6sfgs9-python3.14-ttkbootstrap-2.2.6-dist \
  /nix/store/kvv2rdcniw855kdy7k998nfsnvlbzl85-ausweiskopie-0.1.4 \
  /nix/store/43byygqj7mvfwdr43w8b9h08v6a7k166-python3.13-ttkbootstrap-2.2.6-dist \
  /nix/store/wlaf9k9lapkfqizb9ir79gfk9kfa12ai-python3.14-ttkbootstrap-2.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.ttkbootstrap
- python313Packages.ttkbootstrap
- ausweiskopie

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.ttkbootstrap
- python313Packages.ttkbootstrap
- ausweiskopie

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- ausweiskopie
- python313Packages.ttkbootstrap
- python314Packages.ttkbootstrap
