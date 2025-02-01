From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jobspy: init at 1.1.75
Date: Sat, 01 Feb 2025 10:00:14 +0000
Message-ID: <377584.c2628884865@nixpkgs.nixlore.dev>
In-Reply-To: <377584@nixpkgs.nixlore.dev>
References: <377584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377584#issuecomment-2628884865
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377584`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13087485960

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377584-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zlrzxrkf3smjqipv783s735s7n13iy9d-python3.12-jobspy-1.1.75 \
  /nix/store/fllb39piqx68hpifldmp10wsd55mbfac-python3.12-jobspy-1.1.75-dist \
  /nix/store/fq0i8qkyd7qj4c7sdv15m2l840m2cg8w-python3.13-jobspy-1.1.75 \
  /nix/store/54zmwzj93pv15b3lq5fw5chddq80wb1r-python3.13-jobspy-1.1.75-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377584-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j692262df8bvjby7487415ap0mdxf6lq-python3.12-jobspy-1.1.75 \
  /nix/store/dx9dprr5hnrlbsnd7ffimbaw7hb2gqmc-python3.12-jobspy-1.1.75-dist \
  /nix/store/1rp3jcbykmncasypx2pc61ajyajiiy4k-python3.13-jobspy-1.1.75 \
  /nix/store/9n5mffxn7ls3l3l7ifpij64lvx8k9pi3-python3.13-jobspy-1.1.75-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377584-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/30iskhq87czh1amfz6l3b0d20xyi8f59-python3.12-jobspy-1.1.75 \
  /nix/store/vrij5j9wxyfgj1gm8mqdibk03vk3b452-python3.12-jobspy-1.1.75-dist \
  /nix/store/14kk7z14g6mjqb0x8ijmxhlyw8a8vn1k-python3.13-jobspy-1.1.75 \
  /nix/store/vlff7mzih4cjvv4350g9vv4plbcabpmw-python3.13-jobspy-1.1.75-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377584-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mg8bq0z27a8xrpb3fqhc19xw4xbgfwck-python3.12-jobspy-1.1.75 \
  /nix/store/mjd957471l4xmdd0rrgknhf85sc28k67-python3.12-jobspy-1.1.75-dist \
  /nix/store/3bfqf7bkgji3w14d191wdfdwbd8manrn-python3.13-jobspy-1.1.75 \
  /nix/store/3cajbnd3a543zvz8i1rlplw6ngjzaap1-python3.13-jobspy-1.1.75-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist
