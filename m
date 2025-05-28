From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.commitizen: 4.7.1 -> 4.8.2
Date: Wed, 28 May 2025 03:15:24 +0000
Message-ID: <411603.c2914762784@nixpkgs.nixlore.dev>
In-Reply-To: <411603@nixpkgs.nixlore.dev>
References: <411603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411603#issuecomment-2914762784
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411603`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15290474575

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411603-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d2jz1x2nklnm6230nk333j2nfznnjvr6-python3.12-commitizen-4.8.2 \
  /nix/store/xhp9bcwbap641i7ah1cw8q6w0grkj51m-python3.12-commitizen-4.8.2-dist \
  /nix/store/s6mais17lqv8vpg5faji092x6573l14k-python3.13-commitizen-4.8.2 \
  /nix/store/ji2lzr8wcaigq06av001aljbvnw77r1k-python3.13-commitizen-4.8.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411603-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/81jzmik6gdix48zdjzh0030r5fgxdmvd-python3.12-commitizen-4.8.2 \
  /nix/store/15rmgbzn6hnzr6yqlssdrijwaar7id7k-python3.12-commitizen-4.8.2-dist \
  /nix/store/jwr9z69mcipqfar0vbyh36d8g7vnajnp-python3.13-commitizen-4.8.2 \
  /nix/store/kawsmkwlylh3znjph8j2qr6mqwj1f1m1-python3.13-commitizen-4.8.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411603-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/56crqh663xjp8jdmvb3fiffam87w2zwm-python3.12-commitizen-4.8.2 \
  /nix/store/gpm9h6yaip0w4icchi4d8f390fcd035g-python3.12-commitizen-4.8.2-dist \
  /nix/store/vvcybml396zwmi38w724ihx9nj20ll3j-python3.13-commitizen-4.8.2 \
  /nix/store/wgkhkm41y35z9571lpzmlqzyy2d46g83-python3.13-commitizen-4.8.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411603-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nkfpy2ayhbh8bznyqhw37g3czaw6n28a-python3.12-commitizen-4.8.2 \
  /nix/store/dff88027m5rrkafycd5diw2x6pny2cay-python3.12-commitizen-4.8.2-dist \
  /nix/store/rabraqzspb0ahbw5zf74y9blqn68mydb-python3.13-commitizen-4.8.2 \
  /nix/store/wdn0wk9d9fkkb1lxdwn10lxm18139vc4-python3.13-commitizen-4.8.2-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- commitizen (python312Packages.commitizen)
- commitizen.dist (python312Packages.commitizen.dist)
- python313Packages.commitizen
- python313Packages.commitizen.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- commitizen (python312Packages.commitizen)
- commitizen.dist (python312Packages.commitizen.dist)
- python313Packages.commitizen
- python313Packages.commitizen.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- commitizen (python312Packages.commitizen)
- commitizen.dist (python312Packages.commitizen.dist)
- python313Packages.commitizen
- python313Packages.commitizen.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- commitizen (python312Packages.commitizen)
- commitizen.dist (python312Packages.commitizen.dist)
- python313Packages.commitizen
- python313Packages.commitizen.dist
