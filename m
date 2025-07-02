From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alertmanager-ntfy: 0-unstable-2025-06-27 -> 1.0.0
Date: Wed, 02 Jul 2025 14:29:19 +0000
Message-ID: <421804.c3028102207@nixpkgs.nixlore.dev>
In-Reply-To: <421804@nixpkgs.nixlore.dev>
References: <421804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421804#issuecomment-3028102207
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421804`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16027802473

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421804-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aywd8lz77h9vfvxw3pjnkq9isfljk0pb-alertmanager-ntfy-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421804-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xyzdgvmy4pk7brzpfj0ap30244nayxlk-alertmanager-ntfy-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-421804-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lylxn7pk4rzvrzl9qabpfcd1lwvqx7sr-alertmanager-ntfy-1.0.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- alertmanager-ntfy

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- alertmanager-ntfy

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- alertmanager-ntfy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- alertmanager-ntfy
