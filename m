From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samply: 0.12.0 -> 0.13.1, useFetchCargoVendor and refactor
Date: Wed, 12 Feb 2025 23:47:31 +0000
Message-ID: <381595.c2655099591@nixpkgs.nixlore.dev>
In-Reply-To: <381595@nixpkgs.nixlore.dev>
References: <381595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381595#issuecomment-2655099591
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 381595`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13296990711

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-381595-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lwngzw1qhr43z8b5i87zw2q97s7wf9d5-samply-0.13.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-381595-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l9ql00hcrmw3v999hm8zl82lbzvbh1jc-samply-0.13.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-381595-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7ks3i8jnxp3yac6iicwc34vxkic26z9y-samply-0.13.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-381595-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/670bs5ls0sw71m58f2r6z2aykw5z1zs0-samply-0.13.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- samply

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- samply

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- samply

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- samply
