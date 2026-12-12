From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bzip3, cutemaze, gpx-viewer, recoverjpeg and 6 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:03:21 +0000
Message-ID: <600997.c7645948019@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997#issuecomment-7645948019
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600997`
Commit: [`f83bb1f7bd0d3b5aabaf34492841a51f01441237`](https://github.com/NixOS/nixpkgs/commit/f83bb1f7bd0d3b5aabaf34492841a51f01441237) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f83bb1f7bd0d3b5aabaf34492841a51f01441237..pull/600997/head))
Merge: [`0f4215365b155f6b2938e6365d3de99cac274106`](https://github.com/NixOS/nixpkgs/commit/0f4215365b155f6b2938e6365d3de99cac274106)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48872174351/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ayi0iw98mg83r174q70z7b3j4kkn04a-ouch-0.8.3 \
  /nix/store/0ba7bvj84c9wsj7k0vj1p2k83gf035va-texworks-0.6.11 \
  /nix/store/q4wgdmmni38dkql8i4q7lirhdz2y43j6-spectre-meltdown-checker-26.36.0913490 \
  /nix/store/2m2m9jh2dcxl2kx35liayb8ah6sxfsbk-sc-im-0.8.5 \
  /nix/store/jr16iwl7q1gf5915fyikv983bwbccc3l-bzip3-1.5.5-dev \
  /nix/store/5nahbfy89wgcy2adlia3jwn0lnqcp3l7-recoverjpeg-2.6.3 \
  /nix/store/y8qfq04iz8w9hnc20qd3qs50rakanxsn-gpx-viewer-0.5.0 \
  /nix/store/p6fk493n2lcy7r5vvl6s37mn5s7963d2-ugrep-7.8.5 \
  /nix/store/ahc7gnk1rrafh29sj8aqkhhf0cbisisn-shocco-1.0 \
  /nix/store/r3v1jws01ajgygqwsbnna0l9n6m6niyg-ttwatch-2020-06-24 \
  /nix/store/z1v4ycv4iarh1s1d5m1058vprq2xm5ql-bzip3-1.5.5 \
  /nix/store/l29f7mbmxs697bwyhzrcsmapi38df9km-roundup-0.0.6 \
  /nix/store/pd0cl1riydq0bkd8ig50blrn6jl51g7q-ytfzf-2.6.2 \
  /nix/store/h70dvvshbjsga044x9hijpqrjdzxw8x0-ouch-0.8.3 \
  /nix/store/kd9mqyjdk6jpnasaimrqq32bsr5ljs30-bzip3-1.5.5-bin \
  /nix/store/amfjiw00xxwp70dvxinnyg6i31xljwqq-cutemaze-1.3.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lqds56w2svwy1dgs24dj3sy7hikxz1m8-texworks-0.6.11 \
  /nix/store/4sqhxv4vm0p8hbc4n247rck869n8ac1y-ytfzf-2.6.2 \
  /nix/store/ypkyrr83csllabvnb5jfdkg3mx21zpij-ttwatch-2020-06-24 \
  /nix/store/hmvy3692w95lv1f81nmb4l1fh1691r0n-bzip3-1.5.5-dev \
  /nix/store/qrshghy7l48bd1cpmzlqrb0dqh8r5fqd-recoverjpeg-2.6.3 \
  /nix/store/qmf76jw6ypr3gc3vcd86xc4c9j5bmk40-roundup-0.0.6 \
  /nix/store/6dwm9jp2v8na9kjq8jbrsrm21157drda-ugrep-7.8.5 \
  /nix/store/pkrbif1zdx9b7d6j8ic7bhjnv9k1fafb-gpx-viewer-0.5.0 \
  /nix/store/a8jqdcvgny4b3zmpx2wzkjcbdq43im5y-shocco-1.0 \
  /nix/store/yrz1s8s2kyjww66yq500jbscy6iiygiq-spectre-meltdown-checker-26.36.0913490 \
  /nix/store/65n05hcgvy2jm93khs853ci8d1v6a1cm-ouch-0.8.3 \
  /nix/store/b269cdf5c447r3n6c85dvq1yx48xg0qz-cutemaze-1.3.7 \
  /nix/store/vq3h8az0cykg0mb4sq8fsfbjn5gd5dgl-bzip3-1.5.5-bin \
  /nix/store/hk41z47mbpr9y367sw4hn97g4s6pgh2z-bzip3-1.5.5 \
  /nix/store/bqcq49k1qr0cfnqp6xhb87yrisjlk386-ouch-0.8.3 \
  /nix/store/rqvr4b0z052gl5plfk2pf0pan4h9w2z0-sc-im-0.8.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3ab4pkyjxqz1hzj2ypl4dq696x8xdyj-shocco-1.0 \
  /nix/store/zpmxibcgsxknqa8d42ab2w1g184r0bq3-ugrep-7.8.5 \
  /nix/store/pwb82pyqa0clkix0939bvjicbbf3nnwz-bzip3-1.5.5 \
  /nix/store/hp8682s3nlv8qsd26lv9qcn7c2qxv0gs-bzip3-1.5.5-dev \
  /nix/store/lxbqnf9a7wjig2wmla7z7nrbnyv89c5f-ytfzf-2.6.2 \
  /nix/store/wr9lsp7rrg836khbaqs5q881pfic58i7-bzip3-1.5.5-bin \
  /nix/store/l73gndxvkhc1y2wrfjkm43f7j36f3vrd-roundup-0.0.6 \
  /nix/store/mxlmg0padsgnl5n489r1c9n86j5j7yn8-ouch-0.8.3 \
  /nix/store/gpqyap1ip3hsq3pjaw1zz6wacxfihlgs-cutemaze-1.3.7 \
  /nix/store/vrc52rqskawfidm5c429zs1nav26y8i7-ouch-0.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- bzip3
- ouch
- ouch-rar
- recoverjpeg
- roundup
- sc-im
- shocco
- spectre-meltdown-checker
- gpx-viewer
- ttwatch
- ugrep
- cutemaze
- texworks
- ytfzf

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- bzip3
- ouch
- ouch-rar
- recoverjpeg
- roundup
- sc-im
- shocco
- spectre-meltdown-checker
- gpx-viewer
- ttwatch
- ugrep
- texworks
- cutemaze
- ytfzf

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sc-im

  :white_check_mark: 8 packages built:

- bzip3
- cutemaze
- ouch
- ouch-rar
- roundup
- shocco
- ugrep
- ytfzf
