From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.04.18 -> 2025.05.05
Date: Tue, 06 May 2025 15:57:27 +0000
Message-ID: <404673.c2855117403@nixpkgs.nixlore.dev>
In-Reply-To: <404673@nixpkgs.nixlore.dev>
References: <404673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404673#issuecomment-2855117403
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404673`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14864028472

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404673-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nvxb2jqfkjgnw3mpjp49bj16lzrpczmi-ytdl-sub-2025.05.05 \
  /nix/store/bwq52gml25silrcsh1wys0jkkbs75vc3-ytdl-sub-2025.05.05-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404673-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p7q200ckhpav2inx8q5dpjjl24fpz8h8-ytdl-sub-2025.05.05 \
  /nix/store/zkbnqd5iacs0hh5qbd4zlb8dpq0yxmq9-ytdl-sub-2025.05.05-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-404673-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bf87yv97b4b2rly4faljmgapwyd5h934-ytdl-sub-2025.05.05 \
  /nix/store/sxbh5qfsz7lx1qig3s91kzs83jiwsfbc-ytdl-sub-2025.05.05-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist
