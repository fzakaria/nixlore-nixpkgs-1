From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyk: 3.39.0 -> 3.42.0
Date: Mon, 05 May 2025 22:57:15 +0000
Message-ID: <404182.c2852567828@nixpkgs.nixlore.dev>
In-Reply-To: <404182@nixpkgs.nixlore.dev>
References: <404182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404182#issuecomment-2852567828
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404182`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14847863053

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404182-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9qcsb4w2arvwv3ji2alzwk64jh07bwmz-anyk-3.42.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404182-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iy9xb59wrdik0zahy88wgj6rvfyh9w97-anyk-3.42.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- anyk

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- anyk
