From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tektoncd-cli-pac: init at 0.37.0
Date: Thu, 18 Sep 2025 11:01:38 +0000
Message-ID: <411357.c3306826912@nixpkgs.nixlore.dev>
In-Reply-To: <411357@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357#issuecomment-3306826912
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411357`
Commit: [`1e66baf758ea888bb7e3fe67bd81038131465bfd`](https://github.com/NixOS/nixpkgs/commit/1e66baf758ea888bb7e3fe67bd81038131465bfd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e66baf758ea888bb7e3fe67bd81038131465bfd..pull/411357/head))
Merge: [`2456b14aa3c913fc86226d693e9c3d3cf1e884ad`](https://github.com/NixOS/nixpkgs/commit/2456b14aa3c913fc86226d693e9c3d3cf1e884ad)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17826066920

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411357-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1r4j42615fsw3z93qhg3pikikvgcd7zd-tektoncd-cli-pac-0.37.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411357-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3nrlxdllxsxhg95l67a3iar56zqybf9l-tektoncd-cli-pac-0.37.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411357-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h8iaiabc6a0rdgry65a6wsxqwbnnlyg3-tektoncd-cli-pac-0.37.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411357-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sj3fvrvnldgc53qxll3p9wq4qskyg4nr-tektoncd-cli-pac-0.37.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tektoncd-cli-pac

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tektoncd-cli-pac

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tektoncd-cli-pac

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tektoncd-cli-pac
