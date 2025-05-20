From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: 0.8.1 -> 0.8.3, fix build on x86_64-darwin
Date: Tue, 20 May 2025 02:01:19 +0000
Message-ID: <408905.c2892683706@nixpkgs.nixlore.dev>
In-Reply-To: <408905@nixpkgs.nixlore.dev>
References: <408905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408905#issuecomment-2892683706
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 408905`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15127096874

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-408905-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0k1740199g4df3qw5dapfmigmpb8wbvm-glance-0.8.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-408905-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/39y1w5fnqnilzvkmbr35kmmbr0fb0a2c-glance-0.8.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-408905-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vbqsbhzxh2c9viqwaqlq0bwsbsb8cabc-glance-0.8.3
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- glance

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- glance
