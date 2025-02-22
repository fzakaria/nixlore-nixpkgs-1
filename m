From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: prefer environment cargo
Date: Sat, 22 Feb 2025 16:26:52 +0000
Message-ID: <384044.c2676291781@nixpkgs.nixlore.dev>
In-Reply-To: <384044@nixpkgs.nixlore.dev>
References: <384044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384044#issuecomment-2676291781
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384044`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13474563632

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384044-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2v7cczvli6kvs8nlfs87g6drwbxmyzql-crate2nix-0.14.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384044-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f88c4bb18x2njbapmbf435s24hgy7x2h-crate2nix-0.14.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-384044-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5jly4wnr1nsv6mrhn636qqdl7zkx8r3n-crate2nix-0.14.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-384044-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wr0flwzs8h17101hv4k0jgxx3lchjqgw-crate2nix-0.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crate2nix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crate2nix

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- crate2nix

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- crate2nix
