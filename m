From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dict, gnuastro, gpscorrelate, mepo and 2 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 13:34:30 +0000
Message-ID: <601095.c7652506115@nixpkgs.nixlore.dev>
In-Reply-To: <601095@nixpkgs.nixlore.dev>
References: <601095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601095#issuecomment-7652506115
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601095`
Commit: [`679a6bab2f2117455be925122463798877332ecc`](https://github.com/NixOS/nixpkgs/commit/679a6bab2f2117455be925122463798877332ecc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/679a6bab2f2117455be925122463798877332ecc..pull/601095/head))
Merge: [`95905ba4ba677717f537c07a54c8273a7228e8e0`](https://github.com/NixOS/nixpkgs/commit/95905ba4ba677717f537c07a54c8273a7228e8e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48955755227/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xm1cfijvnfgh333qzkyvdkkpg5ja5nkg-gnuastro-0.24 \
  /nix/store/q44500fr98f7af38ggkaca00hpgpj6n1-mod_mbtiles-0-unstable-2022-05-25 \
  /nix/store/d5v9syybjbdymxfif382y90wpplqxiqd-dict-db-wiktionary-20240901 \
  /nix/store/v98m0sjgc38y7v2sph0vg35jd3hzwn9z-mepo-1.3.4 \
  /nix/store/qjgmfrc7574zn8wd3pkic7bi0h77nfag-hare-http-0.26.0.1 \
  /nix/store/8923pbai9b6h760qxzxnr5mvyyh6fpyz-gpscorrelate-2.4 \
  /nix/store/92l5dwqwci2f34y6vkncijrm0j941yfw-dictd-1.13.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1r8m676xb3f0l3vx5g79lhb15iaznm2y-mepo-1.3.4 \
  /nix/store/2qbznfaiym8dszmj0zk1n15ks4f3n4v3-dict-db-wiktionary-20240901 \
  /nix/store/fwwskbvlmy1i0hnd305riczm45cc7yk1-mod_mbtiles-0-unstable-2022-05-25 \
  /nix/store/cawy6fhmxxzp2nj9wc760kcy1xz7ag6l-hare-http-0.26.0.1 \
  /nix/store/ymf4d5brkj6kjcff1ldv5i9vbkxalri6-dictd-1.13.3 \
  /nix/store/zyh9scyal5kgyqx7sbk0p03z92d5g7jq-gpscorrelate-2.4 \
  /nix/store/nwwxvv2v87l8z3fl5y25pikab7ffyapa-gnuastro-0.24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z7wycxaifhc0h9y202r1gyggf2415qq8-gnuastro-0.24 \
  /nix/store/1xvsbg6rw822hhkdqa84y6mbjrfczfjg-dictd-1.13.3 \
  /nix/store/8v80zprhzfcvhwlq8wrmbpm5kfawm319-mod_mbtiles-0-unstable-2022-05-25 \
  /nix/store/lhh05hpwfqw8lrr0qzilc01d1g5cpa34-dict-db-wiktionary-20240901 \
  /nix/store/1i3ack3yg7mrnzgnhs89h78iy2q2y81i-gpscorrelate-2.4
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- dict
- dictdDBs.wiktionary
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- gnuastro
- gpscorrelate
- hareThirdParty.hare-http
- mepo

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- dict
- dictdDBs.wiktionary
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- gnuastro
- gpscorrelate
- hareThirdParty.hare-http
- mepo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- dict
- dictdDBs.wiktionary
- gnuastro
- gpscorrelate
