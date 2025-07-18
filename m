From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/chhoto-url: init module
Date: Fri, 18 Jul 2025 10:12:56 +0000
Message-ID: <424630.c3088914547@nixpkgs.nixlore.dev>
In-Reply-To: <424630@nixpkgs.nixlore.dev>
References: <424630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424630#issuecomment-3088914547
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424630`
Commit: [`b6ebd3bac96cc9bb55c3ad337a38de49ddec875b`](https://github.com/NixOS/nixpkgs/commit/b6ebd3bac96cc9bb55c3ad337a38de49ddec875b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6ebd3bac96cc9bb55c3ad337a38de49ddec875b..pull/424630/head))
Merge: [`dde7271fcda75baaac5bbe41648c8c470c1d19b2`](https://github.com/NixOS/nixpkgs/commit/dde7271fcda75baaac5bbe41648c8c470c1d19b2)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16367800722

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424630-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w7lp0744k69ydk823qixxrr3m49bc0gl-chhoto-url-6.2.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424630-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i25ba5k4ypjhs0pbiw6s9c49752afbxp-chhoto-url-6.2.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-424630-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wzfxgv6jhmqi8bpx9zyxmqq6zh4mal8m-chhoto-url-6.2.8
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url
