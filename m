From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] kanidm-provision: 1.2.1 -> 1.3.0
Date: Sun, 08 Jun 2025 16:40:24 +0000
Message-ID: <415062.c2954168577@nixpkgs.nixlore.dev>
In-Reply-To: <415062@nixpkgs.nixlore.dev>
References: <415062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415062#issuecomment-2954168577
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415062`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15520459628

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415062-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2nhbrmh791slvc62hanldqf0ma801aqq-kanidm-provision-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415062-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fldaa2yv6cizr06n3xx73syay7g8nsk5-kanidm-provision-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415062-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0wisf6wzcj2q7ifm343kirxbny3mr179-kanidm-provision-1.3.0
```
---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- kanidm-provision

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- kanidm-provision

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kanidm-provision

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kanidm-provision
