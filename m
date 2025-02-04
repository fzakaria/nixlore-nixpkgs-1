From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashrat: 1.22 -> 1.23 and refactor
Date: Tue, 04 Feb 2025 17:24:21 +0000
Message-ID: <379338.c2634612532@nixpkgs.nixlore.dev>
In-Reply-To: <379338@nixpkgs.nixlore.dev>
References: <379338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379338#issuecomment-2634612532
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 379338`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13140392149

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379338-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s7gdingm812km342f4vfx9v5kp1yb7fp-hashrat-1.23
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379338-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/irf7wcvzdpjgxp2g0b4qip7a8q6zq24h-hashrat-1.23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hashrat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hashrat
