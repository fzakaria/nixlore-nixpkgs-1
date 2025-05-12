From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proksi: 0.5.3-unstable-2025-05-05 -> 0.5.3-unstable-2025-05-12
Date: Mon, 12 May 2025 22:53:01 +0000
Message-ID: <406596.c2874396044@nixpkgs.nixlore.dev>
In-Reply-To: <406596@nixpkgs.nixlore.dev>
References: <406596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406596#issuecomment-2874396044
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406596`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14983824774

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406596-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x432ccap82c1jhay0agf409k4sf37msn-proksi-0.5.3-unstable-2025-05-12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406596-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p5kgxrh0ldk59s06nm27j3fb33lbv8n6-proksi-0.5.3-unstable-2025-05-12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-406596-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6bahcl006jnj74a0brgjrz47k25gllry-proksi-0.5.3-unstable-2025-05-12
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi
