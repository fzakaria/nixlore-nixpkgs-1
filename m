From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glitchtip: 5.0.1 -> 5.0.4
Date: Tue, 27 May 2025 16:23:56 +0000
Message-ID: <411453.c2913210262@nixpkgs.nixlore.dev>
In-Reply-To: <411453@nixpkgs.nixlore.dev>
References: <411453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411453#issuecomment-2913210262
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411453`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15280299987

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411453-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vqgl8z7xzpl0i1hf35swnddba87lanpd-glitchtip-5.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411453-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/613qbyzsrimzv687y13415915bym1r1b-glitchtip-5.0.4
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- glitchtip

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- glitchtip

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- glitchtip

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- glitchtip
