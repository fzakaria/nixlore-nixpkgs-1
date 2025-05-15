From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: init at 0.4.0
Date: Thu, 15 May 2025 22:05:48 +0000
Message-ID: <407462.c2885156174@nixpkgs.nixlore.dev>
In-Reply-To: <407462@nixpkgs.nixlore.dev>
References: <407462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407462#issuecomment-2885156174
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 407462`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15055971057

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407462-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gwzzdw1w87xw6ljhzwxmmxs0fhqjp8fp-oniux-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407462-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9z7xsf2rh6z7gak0yd2srhl33rx58ii1-oniux-0.4.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- oniux

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- oniux
