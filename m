From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: 0.7.13 -> 0.8.1
Date: Tue, 13 May 2025 20:36:36 +0000
Message-ID: <406849.c2877881467@nixpkgs.nixlore.dev>
In-Reply-To: <406849@nixpkgs.nixlore.dev>
References: <406849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406849#issuecomment-2877881467
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406849`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15006159357

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406849-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dxqg6s0i1diyr2y8ylj1q7gm8vxij3jz-glance-0.8.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406849-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/144k74lgwg85x8qkz3d6bp9m67k58s3b-glance-0.8.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-406849-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p3vs8nv56q0rc6v5xv4xn9w5r5qj1n8h-glance-0.8.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- glance

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- glance
