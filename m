From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.19.1 -> 1.20.0
Date: Fri, 27 Jun 2025 18:26:35 +0000
Message-ID: <420596.c3014023032@nixpkgs.nixlore.dev>
In-Reply-To: <420596@nixpkgs.nixlore.dev>
References: <420596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420596#issuecomment-3014023032
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420596`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15933036366

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420596-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b3zz1gi6yal2r04sprkwpqy9m319mfjf-anubis-1.20.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420596-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xlwmgpzhrd1g9f9fqj0g5fvhq00qjhgw-anubis-1.20.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-420596-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fffhra8sg3am5m94sv3pkcrf126gai0m-anubis-1.20.0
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
