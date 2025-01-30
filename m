From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.7.7 -> 1.8.3
Date: Thu, 30 Jan 2025 17:45:33 +0000
Message-ID: <378064.c2625173365@nixpkgs.nixlore.dev>
In-Reply-To: <378064@nixpkgs.nixlore.dev>
References: <378064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378064#issuecomment-2625173365
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378064`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13057956588

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378064-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gl8ima4bvy7bil6awxbmx6c1i7s5al1r-obsidian-1.8.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378064-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y9cgdq4fc5byxdx4kkq1xq1wg0ljmk5x-obsidian-1.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- obsidian

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- obsidian
