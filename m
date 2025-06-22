From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: enable tests
Date: Sun, 22 Jun 2025 00:17:34 +0000
Message-ID: <418873.c2993834650@nixpkgs.nixlore.dev>
In-Reply-To: <418873@nixpkgs.nixlore.dev>
References: <418873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418873#issuecomment-2993834650
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418873`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15800866016

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418873-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rxvdh6j8yw37z27x12swcxvnwcrdx0sd-ytdl-sub-2025.06.12 \
  /nix/store/5bz178qh985fqyn3mq245b2y9y7crnms-ytdl-sub-2025.06.12-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418873-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6nbvzaab5aj6mw89m00sa7zrbm02ayi1-ytdl-sub-2025.06.12 \
  /nix/store/lvs1nzhbpyrdxil2r4pimljkdkpdxfbc-ytdl-sub-2025.06.12-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418873-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/64fsifzkldk2npklyb9cn9rivzfqlgg3-ytdl-sub-2025.06.12 \
  /nix/store/1ahxdd8z9rm0mjchwk9547dlk81h3m0g-ytdl-sub-2025.06.12-dist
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
