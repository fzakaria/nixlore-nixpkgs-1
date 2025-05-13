From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] php81Extensions.blackfire: 1.92.25 -> 1.92.28
Date: Tue, 13 May 2025 14:52:23 +0000
Message-ID: <406463.c2876854012@nixpkgs.nixlore.dev>
In-Reply-To: <406463@nixpkgs.nixlore.dev>
References: <406463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406463#issuecomment-2876854012
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406463`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14999703709

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406463-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lg8h5rwvv1mm3pd1lgnqd5q6p9y9dvva-php-blackfire-1.92.28 \
  /nix/store/fmbr0vg0wz2wrwm4h80gqa0csrp5q6c0-php-blackfire-1.92.28 \
  /nix/store/4axh1fy7qxd8nhvxm0kgk1q3nkvsp431-php-blackfire-1.92.28
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406463-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s357v6xj094rwahl5smaas298ygw4n47-php-blackfire-1.92.28 \
  /nix/store/jpwdsyivbvwmp27h9mjm7b60as9268a7-php-blackfire-1.92.28 \
  /nix/store/2pz6r1ar8qpf0q8a51j6v5a77xwbi9ir-php-blackfire-1.92.28
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-406463-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3760lnz4jk6wlfm71j14a72brh5gzz9y-php-blackfire-1.92.28 \
  /nix/store/21b0shipk341j5li963nq6h69ydmm1n4-php-blackfire-1.92.28 \
  /nix/store/iz4gd7xmw5ya6p0zljqbcahqf6an564i-php-blackfire-1.92.28
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- php81Extensions.blackfire
- php82Extensions.blackfire
- php83Extensions.blackfire

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- php81Extensions.blackfire
- php82Extensions.blackfire
- php83Extensions.blackfire

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- php81Extensions.blackfire
- php82Extensions.blackfire
- php83Extensions.blackfire

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- php81Extensions.blackfire
- php82Extensions.blackfire
- php83Extensions.blackfire
