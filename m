From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.34-17323-92d070729 -> 0.0.36-17736-c86a25079
Date: Thu, 24 Apr 2025 20:04:12 +0000
Message-ID: <386360.c2828732016@nixpkgs.nixlore.dev>
In-Reply-To: <386360@nixpkgs.nixlore.dev>
References: <386360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386360#issuecomment-2828732016
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 386360`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14650202642

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-386360-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2ilb3kklphins7sd9rqcpa3bl2739k7r-rpcs3-0.0.36-17736-c86a25079
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-386360-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rfd8ima631amq5bq49x3960qm9sd9aq0-rpcs3-0.0.36-17736-c86a25079
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rpcs3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rpcs3
