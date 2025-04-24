From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench: 6.3.0 -> 6.4.0
Date: Thu, 24 Apr 2025 22:48:54 +0000
Message-ID: <401319.c2829023561@nixpkgs.nixlore.dev>
In-Reply-To: <401319@nixpkgs.nixlore.dev>
References: <401319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401319#issuecomment-2829023561
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401319`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14653074990

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401319-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fbviljglivij74g4c7gpmpyhgicbxal9-geekbench-6.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401319-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fiw8a1nvjidsww3hzgflkxrvaykl0c06-geekbench-6.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- geekbench (geekbench_6)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- geekbench (geekbench_6)
