From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glitchtip: 5.0.5 -> 5.0.9
Date: Tue, 15 Jul 2025 17:54:10 +0000
Message-ID: <425514.c3074701473@nixpkgs.nixlore.dev>
In-Reply-To: <425514@nixpkgs.nixlore.dev>
References: <425514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425514#issuecomment-3074701473
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425514`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16300510233

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425514-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nnk3jl2zbsa42glhybpizzv4qpl10052-glitchtip-5.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glitchtip

---
### `aarch64-linux`

  :x: 1 package failed to build:

- glitchtip
