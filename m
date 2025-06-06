From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: fix Darwin build
Date: Fri, 06 Jun 2025 18:34:29 +0000
Message-ID: <414565.c2950138107@nixpkgs.nixlore.dev>
In-Reply-To: <414565@nixpkgs.nixlore.dev>
References: <414565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414565#issuecomment-2950138107
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#414565](https://github.com/NixOS/nixpkgs/pull/414565)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414565 -p mupdf -p python313Packages.pymupdf -p python313Packages.pikepdf -p zathura`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15497184841

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414565-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kh2cz8gr6kmm3hy26d3yc93pi565rjdi-mupdf-1.26.1 \
  /nix/store/6zrnjwmh4vnnqz9g4smi9ag69r8v78gb-mupdf-1.26.1-bin \
  /nix/store/1vh8grm2j9q8qy2m0hb1m72n6pkf689l-mupdf-1.26.1-dev \
  /nix/store/s277k78bijh65kiqpzffzizn4f212pgm-mupdf-1.26.1-doc \
  /nix/store/pc063xk29p7c9s6rdlm0cwlrifqm81lk-mupdf-1.26.1-man \
  /nix/store/szch4pqi2ixj5h8b9c7d9ldncss37gsd-python3.13-pikepdf-9.7.1 \
  /nix/store/5fn6jakk711hnrh2chwqq9i38l3w3p6w-python3.13-pikepdf-9.7.1-dist \
  /nix/store/3jqhqplhrjqajz3dcj6pymk7m0gjvg6l-python3.13-pymupdf-1.26.0 \
  /nix/store/ca0vk80p6y2dknjx1lv36l4njn6wj3ai-python3.13-pymupdf-1.26.0-dist \
  /nix/store/ral5bylibgmlmflh4r8yn5vwpjcsrihs-zathura-with-plugins-0.5.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414565-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y6nq39q6526ich55b7zzphg13bq1pfzp-mupdf-1.26.1 \
  /nix/store/k7dj21ksx3dz1bh48rsqsr6lf68yxzxl-mupdf-1.26.1-bin \
  /nix/store/wxwiiykvi7aqial5qmy2g9ry4jkr9drp-mupdf-1.26.1-dev \
  /nix/store/c6jihfszaargm62n5rbfb72gf0fzhbz8-mupdf-1.26.1-doc \
  /nix/store/ljm3jrb08p666ajzqvql5532dh1iv8b1-mupdf-1.26.1-man \
  /nix/store/c0p4qmxyfl7xhqvab9m97yqw2hxqf9c9-python3.13-pikepdf-9.7.1 \
  /nix/store/avvf2g99xv29xsbqm6r19fkmnqibla2m-python3.13-pikepdf-9.7.1-dist \
  /nix/store/gpasv880a7z442wr8am7w8k7hv6zvgb6-python3.13-pymupdf-1.26.0 \
  /nix/store/s5n4wf0f6krzhqj2va3v9d590dzaqr65-python3.13-pymupdf-1.26.0-dist \
  /nix/store/mmq43zzx9xksg3gbkxk1528x2700ghza-zathura-with-plugins-0.5.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414565-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5vv4ms77wf8xs2iynjw5xq15k1yi9vld-mupdf-1.26.1 \
  /nix/store/vg5jaf2slxqpa48xw5b27lp25q5h3lb6-mupdf-1.26.1-bin \
  /nix/store/2aif2x4pz9fy4j4bbbcc6xqncvwkfpgj-mupdf-1.26.1-dev \
  /nix/store/p9d0i52994gb3il8crzlq491a9bnagjw-mupdf-1.26.1-doc \
  /nix/store/wjk8zbg4ipbpmkh15blhnf2ccg9spc2d-mupdf-1.26.1-man \
  /nix/store/f35m4904ri36cbfajzqb8gnka3s878j5-python3.13-pikepdf-9.7.1 \
  /nix/store/ydzy7jby81qq1lz8q8y368kkn6fnk8hq-python3.13-pikepdf-9.7.1-dist \
  /nix/store/ja7c2gpymvsan3wkvqklv9ch8lpppasi-python3.13-pymupdf-1.26.0 \
  /nix/store/s0cniwlq6nkp1nqgnncqbnzgbic2pqjr-python3.13-pymupdf-1.26.0-dist \
  /nix/store/h4ijqygri0bg5ws6q52i3c9rhcrrx5df-zathura-with-plugins-0.5.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414565-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/my7lw9x54vczi6x9rjnx1ffr1n6igk3i-mupdf-1.26.1 \
  /nix/store/lyd727dng2xf1kg15zy9nyvmplg6c3gg-mupdf-1.26.1-bin \
  /nix/store/3ig559cbraz39gqwi385h1mz8lzd6382-mupdf-1.26.1-dev \
  /nix/store/q1g08rxs811vpxjcbjxl9ja94all5g2d-mupdf-1.26.1-doc \
  /nix/store/az175rs456ixjh9svf4dwfpa12jhvs69-mupdf-1.26.1-man \
  /nix/store/ns29b4mvww794fyj7izrcpzwsck865ng-python3.13-pikepdf-9.7.1 \
  /nix/store/ia48w3rka6493szxqnqahxvvhx5jy7qr-python3.13-pikepdf-9.7.1-dist \
  /nix/store/356gi00ga0ivhb4i5jyan220h24sbgfl-python3.13-pymupdf-1.26.0 \
  /nix/store/715b4k4qvrx89safayasbhlzal07wcxs-python3.13-pymupdf-1.26.0-dist \
  /nix/store/f02m5dzv3v27ygs396hdzvvqkv3fgqs3-zathura-with-plugins-0.5.11
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 10 packages built:

- mupdf
- mupdf.bin (mupdf.bin.bin, mupdf.bin.dev, mupdf.bin.doc, mupdf.bin.man)
- mupdf.dev (mupdf.dev.bin, mupdf.dev.dev, mupdf.dev.doc, mupdf.dev.man)
- mupdf.doc (mupdf.doc.bin, mupdf.doc.dev, mupdf.doc.doc, mupdf.doc.man)
- mupdf.man (mupdf.man.bin, mupdf.man.dev, mupdf.man.doc, mupdf.man.man)
- python313Packages.pikepdf
- python313Packages.pikepdf.dist (python313Packages.pikepdf.dist.dist)
- python313Packages.pymupdf
- python313Packages.pymupdf.dist (python313Packages.pymupdf.dist.dist)
- zathura

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 10 packages built:

- mupdf
- mupdf.bin (mupdf.bin.bin, mupdf.bin.dev, mupdf.bin.doc, mupdf.bin.man)
- mupdf.dev (mupdf.dev.bin, mupdf.dev.dev, mupdf.dev.doc, mupdf.dev.man)
- mupdf.doc (mupdf.doc.bin, mupdf.doc.dev, mupdf.doc.doc, mupdf.doc.man)
- mupdf.man (mupdf.man.bin, mupdf.man.dev, mupdf.man.doc, mupdf.man.man)
- python313Packages.pikepdf
- python313Packages.pikepdf.dist (python313Packages.pikepdf.dist.dist)
- python313Packages.pymupdf
- python313Packages.pymupdf.dist (python313Packages.pymupdf.dist.dist)
- zathura

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- mupdf
- mupdf.bin (mupdf.bin.bin, mupdf.bin.dev, mupdf.bin.doc, mupdf.bin.man)
- mupdf.dev (mupdf.dev.bin, mupdf.dev.dev, mupdf.dev.doc, mupdf.dev.man)
- mupdf.doc (mupdf.doc.bin, mupdf.doc.dev, mupdf.doc.doc, mupdf.doc.man)
- mupdf.man (mupdf.man.bin, mupdf.man.dev, mupdf.man.doc, mupdf.man.man)
- python313Packages.pikepdf
- python313Packages.pikepdf.dist (python313Packages.pikepdf.dist.dist)
- python313Packages.pymupdf
- python313Packages.pymupdf.dist (python313Packages.pymupdf.dist.dist)
- zathura

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- mupdf
- mupdf.bin (mupdf.bin.bin, mupdf.bin.dev, mupdf.bin.doc, mupdf.bin.man)
- mupdf.dev (mupdf.dev.bin, mupdf.dev.dev, mupdf.dev.doc, mupdf.dev.man)
- mupdf.doc (mupdf.doc.bin, mupdf.doc.dev, mupdf.doc.doc, mupdf.doc.man)
- mupdf.man (mupdf.man.bin, mupdf.man.dev, mupdf.man.doc, mupdf.man.man)
- python313Packages.pikepdf
- python313Packages.pikepdf.dist (python313Packages.pikepdf.dist.dist)
- python313Packages.pymupdf
- python313Packages.pymupdf.dist (python313Packages.pymupdf.dist.dist)
- zathura
