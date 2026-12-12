From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bb, diod, masscan, pdns-recursor and 3 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:17:02 +0000
Message-ID: <601013.c7646172471@nixpkgs.nixlore.dev>
In-Reply-To: <601013@nixpkgs.nixlore.dev>
References: <601013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601013#issuecomment-7646172471
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601013`
Commit: [`74ec7a2191668c5f6c836c910f741b2175d319dc`](https://github.com/NixOS/nixpkgs/commit/74ec7a2191668c5f6c836c910f741b2175d319dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74ec7a2191668c5f6c836c910f741b2175d319dc..pull/601013/head))
Merge: [`2a6711995e327d02e4942d92bedb06f80f49efef`](https://github.com/NixOS/nixpkgs/commit/2a6711995e327d02e4942d92bedb06f80f49efef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48873061994/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r636a6wmnwali94adhg2a15f3vr3516w-pdns-recursor-5.4.9 \
  /nix/store/fllx87h1y25yk0zf8kxsj2ixgm6wakzi-x11spice-2019-08-20 \
  /nix/store/vhwip16ym0pqfmmmi15g0iwlxdfzbj55-diod-1.1.0 \
  /nix/store/288d86rgy4ri6whijsi5kwhhsc1zzdjz-bb-1.3rc1 \
  /nix/store/cgmvc56fl9bgx4r1zch37s4byzx56jfl-masscan-1.3.2 \
  /nix/store/gr2l8mfzlp6f8962dqcq2fb2nslmacwm-tnat64-0.06 \
  /nix/store/chl27zsdikkvzaqjpy9a3pswwm9yd8yz-vapoursynth-mvtools-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/axkfy6zb82npkqhpqqypm2c77mz7p7ds-vapoursynth-mvtools-24 \
  /nix/store/arraisi418kpj7cls7fcddk089ckh7v4-tnat64-0.06 \
  /nix/store/l53s4rcwa175lj9r6khfrancl1dc96r5-masscan-1.3.2 \
  /nix/store/lrlswk5b6jz7q81l7nlzm6ww8c0wy4g4-x11spice-2019-08-20 \
  /nix/store/1ifsf1vjpd7i8bxa8704n17b3jz2qqhz-bb-1.3rc1 \
  /nix/store/y1djv515r36haac9zjjaz98rwv0s3d67-pdns-recursor-5.4.9 \
  /nix/store/sy3xk80bhrsjhng3sdlfmxbha8ny6lxg-diod-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90b2z03d1zfa400a7irrxlkq16z06k85-vapoursynth-mvtools-24 \
  /nix/store/gilnfwnhc8jh0853x7774mad284cgzxp-bb-1.3rc1
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- masscan
- diod
- tnat64
- vapoursynth-mvtools
- pdns-recursor
- bb
- x11spice

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- masscan
- diod
- tnat64
- vapoursynth-mvtools
- pdns-recursor
- bb
- x11spice

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- masscan

  :white_check_mark: 2 packages built:

- bb
- vapoursynth-mvtools
