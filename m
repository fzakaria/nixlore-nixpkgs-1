From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delineate: init at 0.1.0
Date: Mon, 03 Feb 2025 14:02:43 +0000
Message-ID: <378882.c2631091993@nixpkgs.nixlore.dev>
In-Reply-To: <378882@nixpkgs.nixlore.dev>
References: <378882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378882#issuecomment-2631091993
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378882`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13115061655

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378882-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j4073awp6jj0y346z75g4jbrp3y7jl99-delineate-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378882-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/grspsw777bhmgmik0hjj26s8qjjqyygx-delineate-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- delineate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- delineate
