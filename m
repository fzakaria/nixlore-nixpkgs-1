From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 1.6.0 -> 1.7.0
Date: Thu, 06 Feb 2025 13:20:28 +0000
Message-ID: <379828.c2639812372@nixpkgs.nixlore.dev>
In-Reply-To: <379828@nixpkgs.nixlore.dev>
References: <379828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379828#issuecomment-2639812372
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 379828`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13179618162

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379828-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s0psk0yd71777naw9i5vxi11nq0clfln-gparted-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379828-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j6ls56iiibap66fh936rd6z50515jdxz-gparted-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gparted

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gparted
