From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwe: init at 0.0.17
Date: Sat, 08 Feb 2025 16:52:32 +0000
Message-ID: <379477.c2645841344@nixpkgs.nixlore.dev>
In-Reply-To: <379477@nixpkgs.nixlore.dev>
References: <379477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379477#issuecomment-2645841344
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 379477`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13217461546

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379477-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nw5s7bxm568af7pxh9rzgwxbap8fw3q7-iwe-0.0.16
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379477-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mp4nd1ybbhfc1sv6f2qkc7nvx75syal6-iwe-0.0.16
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379477-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xpa18dnwzgshyjr5s9y20xn0k87cs69j-iwe-0.0.16
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379477-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lcqrwzfqs681rj87012xcb9x16rd304z-iwe-0.0.16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iwe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iwe

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- iwe

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- iwe
