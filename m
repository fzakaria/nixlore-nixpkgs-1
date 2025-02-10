From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: 2.11.26 -> 2.11.30
Date: Mon, 10 Feb 2025 16:09:44 +0000
Message-ID: <379601.c2648534272@nixpkgs.nixlore.dev>
In-Reply-To: <379601@nixpkgs.nixlore.dev>
References: <379601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379601#issuecomment-2648534272
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 379601`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13245116512

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379601-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c9hndshvnpr8v4qbgmdds8ipqlknrqks-stats-2.11.30
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379601-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d1wv6vh28brjpzfzj71yxz7zmfxvkk29-stats-2.11.30
```
---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- stats

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- stats
