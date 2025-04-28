From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: pin prisma-engines to 6.5.0
Date: Mon, 28 Apr 2025 17:55:56 +0000
Message-ID: <402571.c2836043654@nixpkgs.nixlore.dev>
In-Reply-To: <402571@nixpkgs.nixlore.dev>
References: <402571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402571#issuecomment-2836043654
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402571`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14712930711

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402571-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0x3if13sfzkpmxqbm9wajv3kf1pvkny1-zipline-4.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402571-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w13hh83fd6c64in46s2v302wd0dpyfy1-zipline-4.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-402571-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ln0fwqfwgniap2rb4gnabna2pw0v4zaz-zipline-4.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- zipline
