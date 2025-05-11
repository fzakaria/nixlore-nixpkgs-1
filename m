From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 0.5.39 -> 0.5.40
Date: Sun, 11 May 2025 20:01:50 +0000
Message-ID: <405983.c2870092467@nixpkgs.nixlore.dev>
In-Reply-To: <405983@nixpkgs.nixlore.dev>
References: <405983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405983#issuecomment-2870092467
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405983`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14959197623

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405983-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nl6yaxadfimara0frkkyw1dlckg1ak44-unison-code-manager-0.5.40
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-405983-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sb9p1s46zsvamj45ym63r612m47ach2j-unison-code-manager-0.5.40
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- unison-ucm

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unison-ucm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unison-ucm
