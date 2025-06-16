From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.63.0 -> 0.64.0
Date: Mon, 16 Jun 2025 09:21:44 +0000
Message-ID: <417151.c2975750259@nixpkgs.nixlore.dev>
In-Reply-To: <417151@nixpkgs.nixlore.dev>
References: <417151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417151#issuecomment-2975750259
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417151`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15676596302

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-417151-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gam8mafmqar80wd0k50n5q2mikdjxnsn-difftastic-0.64.0 \
  /nix/store/6p3wff26ak724m6qd1b05g5kbkyg8711-nix-unit-2.24.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-417151-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2c1mndqbnkjd95zmiqzanjmw018y8inv-difftastic-0.64.0 \
  /nix/store/pmzmiyc7s5g1j3k638vp65k367ky7hc4-nix-unit-2.24.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-417151-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2drv1ncqadi8zqizv69d7rfc5ps5cp9b-difftastic-0.64.0 \
  /nix/store/h1wpnjrffn4mmdkb5jrg5106hnfylw3g-nix-unit-2.24.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit
