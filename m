From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rembg: 2.0.65 -> 2.0.66
Date: Thu, 15 May 2025 09:29:56 +0000
Message-ID: <407226.c2883170046@nixpkgs.nixlore.dev>
In-Reply-To: <407226@nixpkgs.nixlore.dev>
References: <407226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407226#issuecomment-2883170046
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 407226`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15041444783

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407226-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x4x92vphf3ym0w52qazs40svgnqvfp4g-python3.12-rembg-2.0.66 \
  /nix/store/qsd7mm3wzs9g5qzgz7a86pgxzy2j53hw-python3.12-rembg-2.0.66-dist \
  /nix/store/k1snqimza975qkm5c884d0a7j30iw3cw-python3.13-rembg-2.0.66 \
  /nix/store/fw5qja967w1zniba6fylicpvlrjrwa3a-python3.13-rembg-2.0.66-dist \
  /nix/store/wly8i8czr43qzp1b1f35dg8ydnly0ah4-python3.12-rembg-2.0.66 \
  /nix/store/w6r0jjx3gq111d0zfzyxknfqmgrcqj3a-python3.12-rembg-2.0.66-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- python312Packages.rembg
- python312Packages.rembg.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- rembg
- rembg.dist
