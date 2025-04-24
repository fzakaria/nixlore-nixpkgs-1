From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drip: unbreak, modernize
Date: Thu, 24 Apr 2025 15:59:24 +0000
Message-ID: <394431.c2828138549@nixpkgs.nixlore.dev>
In-Reply-To: <394431@nixpkgs.nixlore.dev>
References: <394431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394431#issuecomment-2828138549
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394431`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14646062641

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394431-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z6jxd2zrp3w8wlpyn206hfwxs87iy287-drip-0.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394431-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q2aff65gmsdhakvj9a5fw9z8pv0k6m2l-drip-0.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- drip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- drip
