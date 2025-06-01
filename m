From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ncdu: 2.8 -> 2.8.2
Date: Sun, 01 Jun 2025 01:21:30 +0000
Message-ID: <412793.c2926245029@nixpkgs.nixlore.dev>
In-Reply-To: <412793@nixpkgs.nixlore.dev>
References: <412793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412793#issuecomment-2926245029
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412793`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15369399039

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412793-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kdz1lswaw2w33ljkpk8ngznqp7ial6ay-ncdu-2.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412793-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qa3srhn68pqpam4110ak7rq3lwcwlc0a-ncdu-2.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412793-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bzxps4f9aq6nafcgx411gz5qgszfb0as-ncdu-2.8.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu
