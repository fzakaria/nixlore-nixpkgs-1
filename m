From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.8.3 -> 1.8.4
Date: Fri, 31 Jan 2025 18:25:48 +0000
Message-ID: <378323.c2628035881@nixpkgs.nixlore.dev>
In-Reply-To: <378323@nixpkgs.nixlore.dev>
References: <378323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378323#issuecomment-2628035881
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378323`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13078489310

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378323-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/na3m4zsw1zwnpl79l926fjjmimb9gdyp-obsidian-1.8.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378323-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/86a5hcm5iwxxsrjaiy94r4r0bgm4lz31-obsidian-1.8.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- obsidian

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- obsidian
