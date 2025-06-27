From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glitchtip: 5.0.4 -> 5.0.5
Date: Fri, 27 Jun 2025 16:23:03 +0000
Message-ID: <420571.c3013621628@nixpkgs.nixlore.dev>
In-Reply-To: <420571@nixpkgs.nixlore.dev>
References: <420571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420571#issuecomment-3013621628
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420571`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15930917260

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420571-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k3155476fhbnr9qcmx2d0rnyffm06nda-glitchtip-5.0.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420571-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f6iigapn6xvnqcyxyslfcgl3j9bpy2id-glitchtip-5.0.5
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- glitchtip

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- glitchtip
