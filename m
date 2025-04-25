From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: 25.02 -> 25.02.4
Date: Fri, 25 Apr 2025 23:47:09 +0000
Message-ID: <401895.c2831624153@nixpkgs.nixlore.dev>
In-Reply-To: <401895@nixpkgs.nixlore.dev>
References: <401895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401895#issuecomment-2831624153
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401895`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14675317790

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401895-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bg131s885fpr71sdp9z9gjpvylgi3cp9-anki-bin-25.02.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401895-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iwm5g8ia1v2106sbfjh69q1m1m0vfpfz-anki-bin-25.02.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anki-bin

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- anki-bin

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- anki-bin
