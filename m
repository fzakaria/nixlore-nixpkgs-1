From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] synapse-admin-etkecc: 0.10.4-etke41 -> 0.11.0-etke42
Date: Wed, 21 May 2025 13:42:09 +0000
Message-ID: <409423.c2898020294@nixpkgs.nixlore.dev>
In-Reply-To: <409423@nixpkgs.nixlore.dev>
References: <409423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409423#issuecomment-2898020294
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409423`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15163569167

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409423-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6jqr99hk29pyk0zdkfahnn88zw8pv0qp-synapse-admin-etkecc-0.11.0-etke42
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409423-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pm24v2qnakzcbnr4dk853bzfyfzcswl0-synapse-admin-etkecc-0.11.0-etke42
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409423-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/55vakjkwqrlkn79l3fmd99cd3czy0hzp-synapse-admin-etkecc-0.11.0-etke42
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
