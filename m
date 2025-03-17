From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: 0.7.6 -> 0.7.7, use finalAttrs pattern
Date: Mon, 17 Mar 2025 16:32:45 +0000
Message-ID: <390711.c2730156576@nixpkgs.nixlore.dev>
In-Reply-To: <390711@nixpkgs.nixlore.dev>
References: <390711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390711#issuecomment-2730156576
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390711`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13904611318

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390711-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0jqj81mafzd4km0cpsm7kva38a8dbgms-glance-0.7.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390711-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kb6j8pcpqz5czcrbw960xxmh1mpd9ch1-glance-0.7.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390711-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9fp6qb7kxrk4mgl30v5ap46900b3110l-glance-0.7.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390711-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gh8zx3wkdpar1y2v1gvdz6nb9sdwbghq-glance-0.7.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- glance
