From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] drumgizmo, jamin, meterbridge, non: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:27:21 +0000
Message-ID: <601211.c7649137111@nixpkgs.nixlore.dev>
In-Reply-To: <601211@nixpkgs.nixlore.dev>
References: <601211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601211#issuecomment-7649137111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601211`
Commit: [`a492db6bdf012be93a20e346cfe2240a917caab0`](https://github.com/NixOS/nixpkgs/commit/a492db6bdf012be93a20e346cfe2240a917caab0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a492db6bdf012be93a20e346cfe2240a917caab0..pull/601211/head))
Merge: [`0c5333aa4f83ea52eaf555b6442b0977e9c82d90`](https://github.com/NixOS/nixpkgs/commit/0c5333aa4f83ea52eaf555b6442b0977e9c82d90)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48957277221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7k9p7c36zhhwpriqhnjw50313mhrm7vj-jamin-0.98.9-unstable-2015-01-14 \
  /nix/store/5shhylzm17ff3r6az6l18ydjnxvww68r-meterbridge-0.9.3 \
  /nix/store/mmf1f0v54nnqxps79vfpxz8ygb30zagy-non-unstable-2021-01-28 \
  /nix/store/dsn0hjlswmqdvl68pfhy9gn4q6hjzgqb-drumgizmo-0.9.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flkf1xggx5iwmy1jp41jb705rlr66jyf-drumgizmo-0.9.20 \
  /nix/store/x4jh6nhw1qhrkk0g1xs4kjhrqqrpsj4r-jamin-0.98.9-unstable-2015-01-14 \
  /nix/store/d80ik45fq55fpjgm1p7vn04d5fiml4g7-meterbridge-0.9.3 \
  /nix/store/nl7dh15qjkpvjzjim8r5rj1gr248p837-non-unstable-2021-01-28
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- drumgizmo
- non
- jamin
- meterbridge

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- drumgizmo
- jamin
- non
- meterbridge
