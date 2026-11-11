From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.airportsdata: 20260803 -> 20261207
Date: Wed, 11 Nov 2026 16:10:18 +0000
Message-ID: <496208.c6800891284@nixpkgs.nixlore.dev>
In-Reply-To: <496208@nixpkgs.nixlore.dev>
References: <496208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496208#issuecomment-6800891284
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111161018.5R2DPdTU0ioLLyHJ4PjpgL6Q8sM0jIljH5XAZrPpeaY@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 496208`
Commit: [`6d722ce1b9bf355dfee5bbfc6061a087c7797559`](https://github.com/NixOS/nixpkgs/commit/6d722ce1b9bf355dfee5bbfc6061a087c7797559) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d722ce1b9bf355dfee5bbfc6061a087c7797559..pull/496208/head))
Merge: [`288456de7f79c3eaa85384f644f2d7d85fc4f763`](https://github.com/NixOS/nixpkgs/commit/288456de7f79c3eaa85384f644f2d7d85fc4f763)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43043365384/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/13242y91nxhajycakzyji5ajkc0nrsl1-python3.13-airportsdata-20261103 \
  /nix/store/3gddkjrg70kcyxki08xs6kacayb03m2y-python3.13-airportsdata-20261103-dist \
  /nix/store/2jyayqksnfk7jz8aq6cd8rni552x6j75-python3.13-outlines-1.2.12-dist \
  /nix/store/jxiz6sah85i39ifx9016m9gv1r68fisc-python3.13-outlines-1.2.12 \
  /nix/store/08655xqdd5lbr6r25g0sb9rlb5vglib3-python3.14-airportsdata-20261103-dist \
  /nix/store/qwzl807w5lbshsmhv2zi419cz2wq85f3-python3.14-airportsdata-20261103
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s866b40y9fmkrw00a19xfdidasn12ffd-python3.13-outlines-1.2.12 \
  /nix/store/x5f8w8fkf4vdc50cawhdpfa68ssqfjgv-python3.14-airportsdata-20261103-dist \
  /nix/store/d1ac4inhajgxxmhlnn6ma8sjvgd3ajsk-python3.13-airportsdata-20261103-dist \
  /nix/store/faaag79f35c0ym83yllyafqxy7cv0lny-python3.13-airportsdata-20261103 \
  /nix/store/gknw3kwznjrgbz71pjfkhs2yn497ak0c-python3.14-airportsdata-20261103 \
  /nix/store/zsr5mghp8gxliwfq1106vqmypq1cvrfw-python3.13-outlines-1.2.12-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwc39sv28ddri1zkwaql291spjccapwq-python3.13-airportsdata-20261103-dist \
  /nix/store/bdrrhwa43ysrav1fj253gifdwvsr5fqa-python3.13-airportsdata-20261103 \
  /nix/store/45jvzshvyfkvlwv5zhjqkdfahcbhwfa0-python3.13-outlines-1.2.12-dist \
  /nix/store/s3z7fpdgv6ya5n5xsg6fg3dx7xkijf4b-python3.14-airportsdata-20261103-dist \
  /nix/store/bm6sda7dmzwna9788ccphzaikly2cc04-python3.13-outlines-1.2.12 \
  /nix/store/7spf6sngqj34m00xqrlryp9g7cwn4m4d-python3.14-airportsdata-20261103
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.vllm
- vllm
- python313Packages.kserve
- python313Packages.torchrl

  :white_check_mark: 3 packages built:

- python313Packages.airportsdata
- python313Packages.outlines
- python314Packages.airportsdata

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.airportsdata
- python313Packages.airportsdata
- python313Packages.outlines

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.airportsdata
- python313Packages.outlines
- python314Packages.airportsdata
