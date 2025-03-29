From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance: 0.7.8 -> 0.7.9
Date: Sat, 29 Mar 2025 18:32:49 +0000
Message-ID: <394397.c2764012602@nixpkgs.nixlore.dev>
In-Reply-To: <394397@nixpkgs.nixlore.dev>
References: <394397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394397#issuecomment-2764012602
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394397`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14148293311

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394397-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qa9y328cv3ncvxypahq8g3zq1c7q3dyv-glance-0.7.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394397-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bz6ky67cg7c7lih7413z2y5vadpblpli-glance-0.7.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-394397-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5iawfnrf0x57zazllfdwis8jzc8cqk7y-glance-0.7.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-394397-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pybqi0qdkq96r531xk05bbn9wwpff7an-glance-0.7.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- glance
