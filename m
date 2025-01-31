From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 3.7.11 -> 3.7.12
Date: Fri, 31 Jan 2025 15:26:51 +0000
Message-ID: <378293.c2627616526@nixpkgs.nixlore.dev>
In-Reply-To: <378293@nixpkgs.nixlore.dev>
References: <378293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378293#issuecomment-2627616526
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378293`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13075378723

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378293-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3157kgss8cxryh3sygg5hxy91chy79my-zipline-3.7.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378293-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wdb9aakp45dwn4dhh2nncmfwblizhhrm-zipline-3.7.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline
