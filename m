From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] aerc: backport an upstream patch for handling of attachments' filenames
Date: Thu, 05 Jun 2025 22:32:21 +0000
Message-ID: <414344.c2946618265@nixpkgs.nixlore.dev>
In-Reply-To: <414344@nixpkgs.nixlore.dev>
References: <414344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414344#issuecomment-2946618265
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414344`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15478525353

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414344-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8w6fiy7az7q94qs4ha2kw1ljbnhgpgxv-aerc-0.18.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414344-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/215m8b1q73ldqfhmagxlgjmi2fxhj3fh-aerc-0.18.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414344-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kadfanq9r8paaz018w43y3p3pg3vhd93-aerc-0.18.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc
