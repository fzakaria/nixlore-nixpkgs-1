From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] synapse-admin: 0.10.0 -> 0.10.3, add updateScript
Date: Mon, 07 Apr 2025 23:29:53 +0000
Message-ID: <395273.c2784855579@nixpkgs.nixlore.dev>
In-Reply-To: <395273@nixpkgs.nixlore.dev>
References: <395273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395273#issuecomment-2784855579
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 395273`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14321462026

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395273-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2k7g2xpvbfpw59rjf7np5mgg8m74mvcp-synapse-admin-0.10.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395273-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6f674y2gplfcrrn5nhflczaa93c4rlnh-synapse-admin-0.10.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395273-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3908jim1vd86nw11fkmmircdiwj0kwwq-synapse-admin-0.10.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395273-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6k9x5w45zz7wnsvj8v3swcxl84l583f0-synapse-admin-0.10.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- synapse-admin

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- synapse-admin
