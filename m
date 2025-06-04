From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] miniserve: 0.28.0 -> 0.29.0, modernize, adopt
Date: Wed, 04 Jun 2025 16:53:17 +0000
Message-ID: <412193.c2940744803@nixpkgs.nixlore.dev>
In-Reply-To: <412193@nixpkgs.nixlore.dev>
References: <412193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412193#issuecomment-2940744803
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412193`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15447723665

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412193-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ssjg0263l2pnnkrpfyr5i79i6i9gr4vb-miniserve-0.29.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412193-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1j404jid6pqh3bxx81kr1mjcdvh6fr8p-miniserve-0.29.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412193-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fjx5v731cnn460vjmg4s34czfxk5m8zr-miniserve-0.29.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- miniserve

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- miniserve
