From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microfetch: 0.4.4 -> 0.4.6
Date: Wed, 29 Jan 2025 21:50:41 +0000
Message-ID: <377799.c2622937330@nixpkgs.nixlore.dev>
In-Reply-To: <377799@nixpkgs.nixlore.dev>
References: <377799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377799#issuecomment-2622937330
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377799`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13040965759

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377799-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ar61d9kiinaq1l3ha7jdnr3yixdxfvlc-microfetch-0.4.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377799-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bdr5n5isibm1qli7i20f45wh0r8h6b24-microfetch-0.4.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- microfetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- microfetch
