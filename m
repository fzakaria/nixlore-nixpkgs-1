From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skimpdf: 1.7.3 -> 1.7.9
Date: Wed, 07 May 2025 15:28:14 +0000
Message-ID: <404780.c2859048813@nixpkgs.nixlore.dev>
In-Reply-To: <404780@nixpkgs.nixlore.dev>
References: <404780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404780#issuecomment-2859048813
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404780`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14887118178

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-404780-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/psi83k7m2z3xmc9qf2h2yifvpvcssc0s-Skim-1.7.9
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- skimpdf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- skimpdf
