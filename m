From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ardour_8, connman_dmenu, das_watchdog, lsp-plugins and 5 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:17:11 +0000
Message-ID: <600695.c7633398605@nixpkgs.nixlore.dev>
In-Reply-To: <600695@nixpkgs.nixlore.dev>
References: <600695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600695#issuecomment-7633398605
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600695`
Commit: [`0d0eb66a8deeaa9ccf13a87bea265cc3be5d8a6f`](https://github.com/NixOS/nixpkgs/commit/0d0eb66a8deeaa9ccf13a87bea265cc3be5d8a6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d0eb66a8deeaa9ccf13a87bea265cc3be5d8a6f..pull/600695/head))
Merge: [`4cc59dcf59b23c08ee36656d90550edc5eb7263e`](https://github.com/NixOS/nixpkgs/commit/4cc59dcf59b23c08ee36656d90550edc5eb7263e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48791715093/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z55rydvqv225m2h0r9v8nhmfcc4scbya-surge-xt-1.3.4 \
  /nix/store/zksxl3a02p9v6lsf4h3vwm3qmnm2110k-easyeffects-8.3.3-debug \
  /nix/store/ba3lhmjl8z6nzq0fwlwbrybs7nxhdkbq-das_watchdog-0-unstable-2015-09-12 \
  /nix/store/axz3gmqmn0a5skfsgyg59a8yb6qpcgv8-surge-1.9.0 \
  /nix/store/78g4i3js4la5xwl5n2dcnjmyvvvz7na3-connman_dmenu-0-unstable-2015-09-29 \
  /nix/store/6gm9a8kwspjrvn0vr0q0ria6xddmjg7j-lsp-plugins-1.2.37-doc \
  /nix/store/6w2bn1lizjh9dp0q9l9z6i1h0sg7a34g-Tambura-1.0 \
  /nix/store/prkfa21fbjl28j0ihdjrpiv1w4wmaycb-gnome-shell-extension-easyeffects-preset-selector-31 \
  /nix/store/dwysysjc34hxbi3j1m9iy580bss8qbx3-moospace-0-unstable-2020-06-10 \
  /nix/store/6lqb0pa0x92fsapl8z17xzvvraxng8lk-lsp-plugins-1.2.37 \
  /nix/store/9847jqp5r723gfmih1v8zdr7y8k00dkc-lsp-plugins-1.2.37-dev \
  /nix/store/014lskhag0am65q6w3a9cc69wpfa7fmi-easyeffects-8.3.3 \
  /nix/store/mgvsm6l20iqw00a32lwpbp66z32yjf7v-zlcompressor-0.6.1 \
  /nix/store/9yahiiyvydmsk42xmjb4p2alsn5vq5m0-ardour-8.12 \
  /nix/store/5pcsa3vr50lxfknfj5qynk3f4mwnh1wm-pulseeffects-4.8.7-unstable-2024-09-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1x9n9zsn5bdq1hfh0gailnwd3i8z56rz-surge-xt-1.3.4 \
  /nix/store/axz4ipvcxq6cdgnfm8fm75p6yj4ix3q8-lsp-plugins-1.2.37-doc \
  /nix/store/vszqhbfqgaan23p99qj7wfjxfh4vl9z3-Tambura-1.0 \
  /nix/store/kwaignbivm4rsyn4dk8pisw4qnzpi2dj-ardour-8.12 \
  /nix/store/dkqxrvd3nvmg4q5zc2v9rjf01gflvvnm-lsp-plugins-1.2.37-dev \
  /nix/store/k43y3kn0aa0aqvyxhjsy68fir3kslbyw-easyeffects-8.3.3 \
  /nix/store/rpq6j1pbi39wpm6j6rim66qz64jjizcf-connman_dmenu-0-unstable-2015-09-29 \
  /nix/store/g0pcily2wszygb8d37qcvjiwrh468k0i-das_watchdog-0-unstable-2015-09-12 \
  /nix/store/hjlyir6jis8n0i7k4mn1ds006hwmxkm6-lsp-plugins-1.2.37 \
  /nix/store/npcl6wza7krdbljrlb2c2ccj7c7kihr0-easyeffects-8.3.3-debug \
  /nix/store/60dgr93vhd47k96fzryf43drzql2z2p5-pulseeffects-4.8.7-unstable-2024-09-17 \
  /nix/store/ad34nwvskak02a75rcqaxgf8jqd7jq30-zlcompressor-0.6.1 \
  /nix/store/6b91wzgvx9p22bhm04wa3fzi6b5032w9-moospace-0-unstable-2020-06-10 \
  /nix/store/x23pmc1cr5ayqybhc8slmwhfksvvdhr2-gnome-shell-extension-easyeffects-preset-selector-31
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6gw381aiw7fpl3c7fa2xkc3a0mwj2pbv-zlcompressor-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- das_watchdog
- connman_dmenu
- ardour_8
- lsp-plugins
- easyeffects
- gnomeExtensions.easyeffects-preset-selector
- surge
- surge-xt
- pulseeffects-legacy
- zlcompressor
- moospace
- tambura

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- das_watchdog
- connman_dmenu
- ardour_8
- lsp-plugins
- easyeffects
- gnomeExtensions.easyeffects-preset-selector
- surge-xt
- pulseeffects-legacy
- zlcompressor
- tambura
- moospace

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zlcompressor
