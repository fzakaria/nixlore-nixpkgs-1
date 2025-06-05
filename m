From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: 2.44.0 -> 2.45.0
Date: Thu, 05 Jun 2025 09:58:29 +0000
Message-ID: <414185.c2943537007@nixpkgs.nixlore.dev>
In-Reply-To: <414185@nixpkgs.nixlore.dev>
References: <414185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414185#issuecomment-2943537007
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414185`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15463994926

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414185-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jwlbs8ifkmdll51mkv3xq0b5cbg83pra-fastfetch-2.45.0 \
  /nix/store/qmd9ka40mai4r53zmf28hmygpcznsh69-fastfetch-2.45.0-man \
  /nix/store/s53ylwjh504lzr6casfllhrpilj478xl-fastfetch-2.45.0 \
  /nix/store/mf183zmic6sns6d7lfxcl01g36q8s5mk-fastfetch-2.45.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414185-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k6gqv15z2hzakrijy6s0c3xk6x7m2z19-fastfetch-2.45.0 \
  /nix/store/85xs60bq87rrbwqkqymdsb8z61mfm694-fastfetch-2.45.0-man \
  /nix/store/y4vhbc29z41cvad2wisfi20kf9brl49y-fastfetch-2.45.0 \
  /nix/store/mfa50fsa08v471apgy7gl610wqh005ph-fastfetch-2.45.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414185-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qahlax8iwbdw8m276cv7v55kz6z2rbw6-fastfetch-2.45.0 \
  /nix/store/3i5202zx68bjj1g44421ayxnscapciww-fastfetch-2.45.0-man \
  /nix/store/spmbmv2xx6bwfdww0iv36g6l3shs465h-fastfetch-2.45.0 \
  /nix/store/bynmqmxaswn876ks5jksjmy8i70hh9cq-fastfetch-2.45.0-man
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
