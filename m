From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piday25: init at 0-unstable-2025-03-13
Date: Sun, 16 Mar 2025 10:57:10 +0000
Message-ID: <390353.c2727331404@nixpkgs.nixlore.dev>
In-Reply-To: <390353@nixpkgs.nixlore.dev>
References: <390353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390353#issuecomment-2727331404
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390353`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13882608279

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390353-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sjfhfzircgdpl48avz6kkbcxy5yl3v2h-piday25-0-unstable-2025-03-13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390353-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i8hj6nynxkznp679bzwg0hf21kfvsj9p-piday25-0-unstable-2025-03-13
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390353-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6sswmsvqx7s5j09j4qm9v2d555k6iagx-piday25-0-unstable-2025-03-13
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390353-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s9rk213s3y601r77kb6f4k8hncccw6x6-piday25-0-unstable-2025-03-13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- piday25

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- piday25

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- piday25

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- piday25
