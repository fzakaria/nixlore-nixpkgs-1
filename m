From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance: 0.8.3 -> 0.8.4
Date: Tue, 10 Jun 2025 10:54:31 +0000
Message-ID: <415543.c2958680561@nixpkgs.nixlore.dev>
In-Reply-To: <415543@nixpkgs.nixlore.dev>
References: <415543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415543#issuecomment-2958680561
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415543`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15557457557

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415543-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m2g6vvibmxvf2hkq5klny1jhz35xzks6-glance-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415543-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/syq4f7kynn3wrcyg47gwybh8asm2x005-glance-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415543-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5n4h0xamhlpqsbb49apcdii3cis3rm5i-glance-0.8.4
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
