From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] anubis{,-xess}: 1.18.0 -> 1.19.1
Date: Thu, 12 Jun 2025 09:55:00 +0000
Message-ID: <415802.c2965947507@nixpkgs.nixlore.dev>
In-Reply-To: <415802@nixpkgs.nixlore.dev>
References: <415802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415802#issuecomment-2965947507
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415802`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15607307992

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415802-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h2y26lhlkwp9prgdc65m5icz3dsxpx3b-anubis-1.19.1 \
  /nix/store/c4612h9yg7xcpk0ny9wkv36xv66z3nbh-anubis-xess-1.19.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415802-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h7hlkpv7m0cdvqp8amh22z6a3sj8pc1l-anubis-1.19.1 \
  /nix/store/wsik87rdnp9m03zyg34ryv5qm628xg27-anubis-xess-1.19.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415802-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p90lgm2z82mycnlnp47kkfd7583i3bnj-anubis-1.19.1 \
  /nix/store/vr0g1jffqvaxamz4k9zzsvg547yjvr4g-anubis-xess-1.19.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- anubis
- anubis-xess

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- anubis
- anubis-xess

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- anubis
- anubis-xess

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- anubis
- anubis-xess
