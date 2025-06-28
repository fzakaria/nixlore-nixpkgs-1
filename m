From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-distributed-owners: init at 0.1.11
Date: Sat, 28 Jun 2025 23:59:52 +0000
Message-ID: <418605.c3016163422@nixpkgs.nixlore.dev>
In-Reply-To: <418605@nixpkgs.nixlore.dev>
References: <418605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418605#issuecomment-3016163422
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418605`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15949392732

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418605-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xqqj5bf1lws689v8k0i0vmw2wp6snwmp-github-distributed-owners-0.1.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418605-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p251k74b4r2f7sslh0hxh9xx0jflrzig-github-distributed-owners-0.1.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418605-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v1ggpr8b71rh7lxrag09v22iclgdq87g-github-distributed-owners-0.1.11
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- github-distributed-owners

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- github-distributed-owners

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- github-distributed-owners

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- github-distributed-owners
