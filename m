From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bash-supergenpass, cht-sh, domination, hivelytracker and 6 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:03:05 +0000
Message-ID: <600691.c7645943321@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691#issuecomment-7645943321
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600691`
Commit: [`323567c3632a6c9dd8ec954c974c05fc006ee8cb`](https://github.com/NixOS/nixpkgs/commit/323567c3632a6c9dd8ec954c974c05fc006ee8cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/323567c3632a6c9dd8ec954c974c05fc006ee8cb..pull/600691/head))
Merge: [`047df47a77cc6104cbd5104b3ae9f461e32fb533`](https://github.com/NixOS/nixpkgs/commit/047df47a77cc6104cbd5104b3ae9f461e32fb533)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48864329943/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klm0ipnvdmsivx3913vndfy5clrw07jn-rrootage-0.23a \
  /nix/store/h0djbb124mg6fxvk16b7fi28dh8vh5j7-merecat-2.31 \
  /nix/store/b6hjg3lk06xs8z4b44xggximk5xy995d-tkman-2.2 \
  /nix/store/3rxw3gwrng5pk2jqsdr9xysrabm7by61-cht.sh-0-unstable-2026-09-22 \
  /nix/store/41xggza46m668hgp2ggcn0cm23csvvzb-bash-supergenpass-0-unstable-2024-03-24 \
  /nix/store/3bv03s4i2zld9p2xyzbywz06jwpfmyjy-hivelytracker-1.9 \
  /nix/store/1mnlbmj33r0y1ranv8r37yd7kqikarjn-domination-1.3.6 \
  /nix/store/2srjd2s76w38bx1p73mxl1ppqmk58qw2-powermanga-0.93.1 \
  /nix/store/92afn6nxz7a7ybai339v0ngafy98blg7-ladybird-0-unstable-2026-11-01 \
  /nix/store/37hrks724bll38h5fc01pjajwnl0zdmd-warzone2100-4.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3s1ira4r30bknrzblwp0309g7jfvz3g-powermanga-0.93.1 \
  /nix/store/vhv2vllcd41qfpx2xbwblbf6hij9190v-cht.sh-0-unstable-2026-09-22 \
  /nix/store/176f895rlby10b78kjr5bw9hq4mdi6f1-merecat-2.31 \
  /nix/store/hh9q7v57mciavhxk5hclvvmjlkw4sadw-ladybird-0-unstable-2026-11-01 \
  /nix/store/riap9mi8ps6fsjhi9gac5k9z2xpllb1n-hivelytracker-1.9 \
  /nix/store/58d39l8vhscikfr5cb2mya1y0w1qsaaz-rrootage-0.23a \
  /nix/store/s1hwmkqx9iqmpcr8z97s57pbidr4gxy5-bash-supergenpass-0-unstable-2024-03-24 \
  /nix/store/6nqmp69b4zwxjjmiihh5rli310irii1b-domination-1.3.6 \
  /nix/store/m1ccis4mlgbn7hjmdf2m99s2a4c0q9zi-warzone2100-4.7.0 \
  /nix/store/m4354j6n42qzmw6kn8j3sxb79gspq64w-tkman-2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pl1pg6b8l3nhaly4a3lsm0fi272in0jc-cht.sh-0-unstable-2026-09-22 \
  /nix/store/hkp3agiczbj9xa7gw20cn9rj557hxcqs-tkman-2.2 \
  /nix/store/g0cj2ny860xwv36vvy08qh15prs5v4pr-ladybird-0-unstable-2026-11-01 \
  /nix/store/ml2lh8xlynp30pkp06lmfkrzg7a9zlsl-domination-1.3.6 \
  /nix/store/3l45d9445x30qv8bbb5hsz96l0wx9809-bash-supergenpass-0-unstable-2024-03-24
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- bash-supergenpass
- cht-sh
- domination
- merecat
- hivelytracker
- powermanga
- tkman
- rrootage
- ladybird
- warzone2100

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- bash-supergenpass
- cht-sh
- domination
- merecat
- hivelytracker
- powermanga
- tkman
- rrootage
- ladybird
- warzone2100

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- bash-supergenpass
- cht-sh
- domination
- ladybird
- tkman
