From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foot: 1.22.0 -> 1.22.2
Date: Wed, 30 Apr 2025 23:58:22 +0000
Message-ID: <403074.c2843755893@nixpkgs.nixlore.dev>
In-Reply-To: <403074@nixpkgs.nixlore.dev>
References: <403074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403074#issuecomment-2843755893
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403074`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14766606492

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403074-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bpxk874jahn4sgj90302nsinrgnms3ly-foot-1.22.2 \
  /nix/store/zxyxldprw4iry9jhhqfr53ysmhajphxr-foot-1.22.2-debug \
  /nix/store/b404kkj5a11igbqkclf1w5j96srpjk3q-foot-1.22.2-terminfo \
  /nix/store/bciql92r04cw37gdkrsbmmp24dfl9yd2-foot-1.22.2-themes
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403074-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pk8s0cam4p2xkv99k1z8ahxwh540qkw9-foot-1.22.2 \
  /nix/store/khva6r42xb1ndhnpzjpx1xppzqlicmgl-foot-1.22.2-debug \
  /nix/store/qiy4ixmh96ac5z2p1dmjrj3xmky0a1fq-foot-1.22.2-terminfo \
  /nix/store/y0n6cvsqm5mx37rbvvjsqbij8rhfs11c-foot-1.22.2-themes
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- foot
- foot.debug
- foot.terminfo
- foot.themes

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- foot
- foot.debug
- foot.terminfo
- foot.themes
