From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] countryfetch: init at 0.1.9
Date: Tue, 11 Mar 2025 20:11:52 +0000
Message-ID: <387620.c2715598990@nixpkgs.nixlore.dev>
In-Reply-To: <387620@nixpkgs.nixlore.dev>
References: <387620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387620#issuecomment-2715598990
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 387620`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13796997331

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-387620-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g3kvdz8lz0a0fc2n2msl53b08ml36548-countryfetch-0.1.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-387620-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qh9yk3n9n0d9nynl5p5wcmz29b02vs1p-countryfetch-0.1.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-387620-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rgaybn24hpqwf18va1d82djbc42biw0g-countryfetch-0.1.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-387620-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jy5pgvnzw8wbhmyijkpjww8bjc18861a-countryfetch-0.1.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- countryfetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- countryfetch

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- countryfetch

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- countryfetch
