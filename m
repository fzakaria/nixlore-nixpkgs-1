From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proksi: init at 0.5.3
Date: Sat, 15 Mar 2025 04:52:11 +0000
Message-ID: <390012.c2726210621@nixpkgs.nixlore.dev>
In-Reply-To: <390012@nixpkgs.nixlore.dev>
References: <390012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390012#issuecomment-2726210621
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390012`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13869476309

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390012-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k7m3p1jnxicsnfi6rgzsysjdkpzxjq0f-proksi-0.5.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390012-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qi48qs5vq7690byi07c3lkinfb6azzf2-proksi-0.5.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390012-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4zpfcd310cgyzrvp0gbm77aq5y3rl6b6-proksi-0.5.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390012-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/948i6b1dmd9xw9nff1jlqb30yzrpzhbz-proksi-0.5.3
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
