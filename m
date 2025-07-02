From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 4.1.2 -> 4.2.0, set meta.platforms
Date: Wed, 02 Jul 2025 22:05:28 +0000
Message-ID: <421785.c3029446394@nixpkgs.nixlore.dev>
In-Reply-To: <421785@nixpkgs.nixlore.dev>
References: <421785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421785#issuecomment-3029446394
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421785`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16036346505

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421785-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7j0llxgxbmv0jq2jimg6z3aah4qda5dw-zipline-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421785-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/spscy656bxln81bhh4n11kjym2n1br8s-zipline-4.2.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline
