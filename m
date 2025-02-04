From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pamix: 1.6 -> 2.0 and refactor
Date: Tue, 04 Feb 2025 01:22:40 +0000
Message-ID: <379220.c2632548010@nixpkgs.nixlore.dev>
In-Reply-To: <379220@nixpkgs.nixlore.dev>
References: <379220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379220#issuecomment-2632548010
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 379220`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13126298657

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379220-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cylxnhkm4mq4v83dj2s1dv01jx05bbgd-pamix-2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379220-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jqm4y8p9da0khkbmlhbdg9gyykl8rcgc-pamix-2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pamix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pamix
