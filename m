From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urbit: 3.1 -> 3.2 (and fix the update script)
Date: Sat, 26 Apr 2025 00:00:37 +0000
Message-ID: <401708.c2831634484@nixpkgs.nixlore.dev>
In-Reply-To: <401708@nixpkgs.nixlore.dev>
References: <401708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401708#issuecomment-2831634484
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401708`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14675435257

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401708-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cfbqf31jw7jqq39dvkkw0r3ki8w264nn-urbit-3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401708-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sd742rdx2jqvli0krxcy03n8cm8izd9f-urbit-3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401708-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kahpf68q1dycm4nfvz6knd1sm81xxaaq-urbit-3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- urbit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- urbit

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- urbit

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- urbit
