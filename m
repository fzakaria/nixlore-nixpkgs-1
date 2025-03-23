From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proksi: init at 0.5.3
Date: Sun, 23 Mar 2025 13:55:30 +0000
Message-ID: <390012.c2746230737@nixpkgs.nixlore.dev>
In-Reply-To: <390012@nixpkgs.nixlore.dev>
References: <390012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390012#issuecomment-2746230737
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390012`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14019515727

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390012-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/scxh2wlz3dcgh2cdx6xbn5syp2p0p4d7-proksi-0.5.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390012-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kx0yrhagc90s7528qs55vj6hh4ydsfsd-proksi-0.5.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390012-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/40ikgp4785shz7fm1d568gqddkhdp997-proksi-0.5.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390012-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rhmv6b8xfpf15ffl0lwdn90jb4vp8hi8-proksi-0.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proksi

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- proksi
