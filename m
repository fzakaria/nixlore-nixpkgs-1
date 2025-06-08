From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: fix failed downcast to NumberFormatStyle when parsing argument
Date: Sun, 08 Jun 2025 13:15:05 +0000
Message-ID: <415015.c2954073373@nixpkgs.nixlore.dev>
In-Reply-To: <415015@nixpkgs.nixlore.dev>
References: <415015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415015#issuecomment-2954073373
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415015`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15518731012

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415015-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7k6x6q81v3awr7z5xpy3d6w4fckdvh7x-tokei-13.0.0-alpha.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415015-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z4m3n4ml09qcj0vhz3mbsbh1xz36via3-tokei-13.0.0-alpha.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415015-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gxy8gqc2dgfxinbafq3iivxsyaq5a7s0-tokei-13.0.0-alpha.8
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei
