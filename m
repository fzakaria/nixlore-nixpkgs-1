From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cernlib, dawn, nlojet, pythia and 3 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:16:49 +0000
Message-ID: <601010.c7646168961@nixpkgs.nixlore.dev>
In-Reply-To: <601010@nixpkgs.nixlore.dev>
References: <601010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601010#issuecomment-7646168961
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601010`
Commit: [`b60e3f0a595675f6f4a3d22de85a539955850a9e`](https://github.com/NixOS/nixpkgs/commit/b60e3f0a595675f6f4a3d22de85a539955850a9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b60e3f0a595675f6f4a3d22de85a539955850a9e..pull/601010/head))
Merge: [`9dce9a78a08e6575e77f993175cdb323c7f7f14f`](https://github.com/NixOS/nixpkgs/commit/9dce9a78a08e6575e77f993175cdb323c7f7f14f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48872835669/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hx8hjj5915nfzlfd5y3xvq13g5lv6bjs-pythia-8.317 \
  /nix/store/i3ki2hgwj1y5hh3cx8pjmij32hqhkg8q-xfitter-2.2.0 \
  /nix/store/0frcqaspp6z9dqrqmm6l3272nmw9af5w-cernlib-2025.09.18.4 \
  /nix/store/n1gh6q7g323gaqs9zl7yf0557xhgm2zr-sacrifice-1.0.0 \
  /nix/store/09ni4z8aabjm7r164j48h1ivzm0d1g1i-nlojet++-4.1.3 \
  /nix/store/55ndv72mrypyz85c17vcyx9m2d7np437-dawn-3.91a \
  /nix/store/yb9i3sbdw24k568dm4nhp6ycgm2jvf4z-sherpa-3.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9k0k4k5h3hg3xwxmzfjq9ab7d0xljav7-cernlib-2025.09.18.4 \
  /nix/store/v0c9vwxbs72ydcsvp9c7lv0rpv7077fm-xfitter-2.2.0 \
  /nix/store/4zk7cdj5zn0a4hlavnwvg0xnq3z3hzk0-sacrifice-1.0.0 \
  /nix/store/lb397ilx2nngxs403qpdf1r838hzp6ml-nlojet++-4.1.3 \
  /nix/store/b0780hry169sknc1dsq5a3qxblyw84ii-dawn-3.91a \
  /nix/store/rys8aynmxrzv5k1gqydzlrbmh8bknhmv-sherpa-3.0.5 \
  /nix/store/8bajcgssqsy83pghhnnaj6dil0imm1q4-pythia-8.317
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nbmi53rh7iayi24sfdbnradcwmkggf5-xfitter-2.2.0 \
  /nix/store/wqx2938kddn1hdhh441a3srznzcmdbb1-dawn-3.91a \
  /nix/store/cn7pbr5kp50xivii2lxybz8zxrmdbg7i-sherpa-3.0.5 \
  /nix/store/qz76mp6kawkxrym82w1vihcbrvhg6qvq-pythia-8.317 \
  /nix/store/w6hcz0mrf24nwsdr4sjxy30zq62x2sq8-nlojet++-4.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- nlojet
- pythia
- sacrifice
- sherpa
- dawn
- cernlib
- xfitter

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- nlojet
- pythia
- sacrifice
- sherpa
- dawn
- cernlib
- xfitter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- dawn
- nlojet
- pythia
- sherpa
- xfitter
