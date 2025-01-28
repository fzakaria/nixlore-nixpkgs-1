From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] har-to-k6: init at 0.14.10
Date: Tue, 28 Jan 2025 11:18:59 +0000
Message-ID: <374901.c2618710509@nixpkgs.nixlore.dev>
In-Reply-To: <374901@nixpkgs.nixlore.dev>
References: <374901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374901#issuecomment-2618710509
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 374901`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13009104542

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-374901-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c2pykri9vnz6wn5mbgpk4l6dfajqhqix-har-to-k6-0.14.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-374901-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4x71lyaykkra345qmz470l3nb7mallnz-har-to-k6-0.14.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-374901-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/flc33q0ln4vnang5qsc397mbxnw8jx58-har-to-k6-0.14.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-374901-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z15nyji6g81dfd73cd8a6xrbvyky4b0r-har-to-k6-0.14.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- har-to-k6

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- har-to-k6

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- har-to-k6

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- har-to-k6
