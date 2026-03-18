From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-pkg-config: init at 0.1.0
Date: Wed, 18 Mar 2026 03:54:24 +0000
Message-ID: <411341.c4079445196@nixpkgs.nixlore.dev>
In-Reply-To: <411341@nixpkgs.nixlore.dev>
References: <411341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411341#issuecomment-4079445196
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411341`
Commit: [`c901de6b43fde98a3ea81ed2f56e2fa9805d12e0`](https://github.com/NixOS/nixpkgs/commit/c901de6b43fde98a3ea81ed2f56e2fa9805d12e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c901de6b43fde98a3ea81ed2f56e2fa9805d12e0..pull/411341/head))
Merge: [`f6eb5d13427c011065d22138af59d36109ae4cd3`](https://github.com/NixOS/nixpkgs/commit/f6eb5d13427c011065d22138af59d36109ae4cd3)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/23228177991

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411341-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/m9k333zqh1aj81n959z50laqxiwjq7bx-python3.13-colcon-pkg-config-0.1.0 \
  /nix/store/xn2wn1677xaid599yw6w38mv54dqx6bq-python3.13-colcon-pkg-config-0.1.0-dist \
  /nix/store/0khmg8vjnf8klnwl534kwbi2r5mbzrhf-python3.14-colcon-pkg-config-0.1.0 \
  /nix/store/3lc8ys4yvzwp8ysjnw5plf0hwm4apfvf-python3.14-colcon-pkg-config-0.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411341-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/hivc10syjy5ydmkc2ssnhswqvg27qn41-python3.13-colcon-pkg-config-0.1.0 \
  /nix/store/7yfs73ml51dycl6ij62iw980565rdz33-python3.13-colcon-pkg-config-0.1.0-dist \
  /nix/store/fhc18qnbq0jnq6pinp4vl1wlnmi2px6j-python3.14-colcon-pkg-config-0.1.0 \
  /nix/store/x1swlw8rqzd1mh4nspsrn1573an01yzx-python3.14-colcon-pkg-config-0.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411341-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/9yadkxxxhq4cyyiw6zkj897zfbnlmwjj-python3.13-colcon-pkg-config-0.1.0 \
  /nix/store/5glwickb7sq1hpmxxhna4bajkf94av56-python3.13-colcon-pkg-config-0.1.0-dist \
  /nix/store/fx77h4w6l7470hprbif5srrmk3n7cj1q-python3.14-colcon-pkg-config-0.1.0 \
  /nix/store/1krn5sa4nw0302n93wy4yksn9pd6bzmh-python3.14-colcon-pkg-config-0.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411341-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/68i6dpa1ny4w3j2r02jckzghz05y6ghk-python3.13-colcon-pkg-config-0.1.0 \
  /nix/store/i7lpg5j4zf3pbn93774pj4vbldzjpag8-python3.13-colcon-pkg-config-0.1.0-dist \
  /nix/store/wfm5fhyqnzh0qlfxrzlpilkn363icbfb-python3.14-colcon-pkg-config-0.1.0 \
  /nix/store/xw9rzcfx108kzjhr43kxbcrzaxcmqxim-python3.14-colcon-pkg-config-0.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.colcon-pkg-config
- python313Packages.colcon-pkg-config.dist
- python314Packages.colcon-pkg-config
- python314Packages.colcon-pkg-config.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.colcon-pkg-config
- python313Packages.colcon-pkg-config.dist
- python314Packages.colcon-pkg-config
- python314Packages.colcon-pkg-config.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.colcon-pkg-config
- python313Packages.colcon-pkg-config.dist
- python314Packages.colcon-pkg-config
- python314Packages.colcon-pkg-config.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.colcon-pkg-config
- python313Packages.colcon-pkg-config.dist
- python314Packages.colcon-pkg-config
- python314Packages.colcon-pkg-config.dist
