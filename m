From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] anubis: refactor, add updateScript, adopt
Date: Wed, 11 Jun 2025 19:54:14 +0000
Message-ID: <415932.c2963982181@nixpkgs.nixlore.dev>
In-Reply-To: <415932@nixpkgs.nixlore.dev>
References: <415932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415932#issuecomment-2963982181
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415932`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15594247803

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415932-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/63bqfkrd539jw1z13r4x80389gqizf4m-anubis-1.19.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415932-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vqy4qy2xdskh65dm7gm2pdlq83xirffh-anubis-1.19.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415932-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qw8mprlyqlz3hmkvzh5qdqvgqzx0klcm-anubis-1.19.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis
