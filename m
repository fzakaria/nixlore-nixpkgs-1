From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] tail-tray: 0.2.20 -> 0.2.21
Date: Tue, 29 Apr 2025 12:44:08 +0000
Message-ID: <402810.c2838689353@nixpkgs.nixlore.dev>
In-Reply-To: <402810@nixpkgs.nixlore.dev>
References: <402810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402810#issuecomment-2838689353
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402810`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14731461934

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402810-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/469hq29kzsifdszfn0j4my511vbdca5l-tail-tray-0.2.21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402810-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qjysfjrlvzadsqrim2kf6dn1pqgk71jz-tail-tray-0.2.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tail-tray

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tail-tray
