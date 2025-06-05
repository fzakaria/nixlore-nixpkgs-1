From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] aerc: backport an upstream patch for handling of attachments' filenames
Date: Thu, 05 Jun 2025 22:08:25 +0000
Message-ID: <414316.c2946508795@nixpkgs.nixlore.dev>
In-Reply-To: <414316@nixpkgs.nixlore.dev>
References: <414316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414316#issuecomment-2946508795
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414316`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15478161543

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414316-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4mh9sy08616gymppb1nf2i63q6nlbdwc-aerc-0.20.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414316-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9cg2fvl99n8054ad8bl50sf07c8cfl8l-aerc-0.20.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414316-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lwly0hhs86r40w2bi6xf9p24a46wj3vz-aerc-0.20.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc
