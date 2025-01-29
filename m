From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: init at 1.4.1
Date: Wed, 29 Jan 2025 16:43:40 +0000
Message-ID: <376799.c2622165700@nixpkgs.nixlore.dev>
In-Reply-To: <376799@nixpkgs.nixlore.dev>
References: <376799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376799#issuecomment-2622165700
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 376799`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13035944299

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-376799-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/808xi8h1cyy19kg8mavgx73hvhjmnds3-bento-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-376799-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jllm4n45idql2j3hb661say9dfyghm10-bento-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bento

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bento
