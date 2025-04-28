From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bluefish: 2.2.16 -> 2.2.17, moderinize, move to by-name
Date: Mon, 28 Apr 2025 21:07:18 +0000
Message-ID: <400238.c2836656328@nixpkgs.nixlore.dev>
In-Reply-To: <400238@nixpkgs.nixlore.dev>
References: <400238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400238#issuecomment-2836656328
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 400238`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14717567000

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400238-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j38zq9p6l2ncaz8rzwn3nal781jh6xx2-bluefish-2.2.17
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400238-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9k59jxwc84zwsyhzkzzyilvfid0vq8zv-bluefish-2.2.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bluefish

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bluefish
