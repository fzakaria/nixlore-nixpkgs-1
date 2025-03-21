From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: init at 1.14.2
Date: Fri, 21 Mar 2025 21:18:19 +0000
Message-ID: <391924.c2744467610@nixpkgs.nixlore.dev>
In-Reply-To: <391924@nixpkgs.nixlore.dev>
References: <391924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391924#issuecomment-2744467610
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 391924`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14000991304

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-391924-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ir6klnfc2122j9fn9ya8qj4wq4bd2mv1-anubis-1.14.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-391924-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mscm54miv5bljq92nyzdpklzn6anpyc9-anubis-1.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- anubis

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- anubis
