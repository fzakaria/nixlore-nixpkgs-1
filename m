From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] countryfetch: 0.1.9 -> 0.2.0
Date: Wed, 04 Jun 2025 15:23:43 +0000
Message-ID: <413941.c2940452651@nixpkgs.nixlore.dev>
In-Reply-To: <413941@nixpkgs.nixlore.dev>
References: <413941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413941#issuecomment-2940452651
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413941`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15446015665

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413941-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zq9gkgq5vqgggjfqfmw6jqfq0rf4smpp-countryfetch-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413941-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bwm79bh5dffi0f2ws52hv8mgkyfhrk9s-countryfetch-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-413941-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/42583aji7cdh33ry26ww7f404p96qv6a-countryfetch-0.2.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- countryfetch

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- countryfetch

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- countryfetch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- countryfetch
