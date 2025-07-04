From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.46.0 -> 2.47.0
Date: Fri, 04 Jul 2025 23:36:37 +0000
Message-ID: <422554.c3037412779@nixpkgs.nixlore.dev>
In-Reply-To: <422554@nixpkgs.nixlore.dev>
References: <422554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422554#issuecomment-3037412779
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422554`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16082183684

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-422554-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/klk0sfpdff85agikr1g9gd7cbg5wsbgz-fastfetch-2.47.0 \
  /nix/store/rfybbrw2rw5r4hfpi022xa82cazjljgr-fastfetch-2.47.0-man \
  /nix/store/n67kqcjj62k1xpfkxhg07j0w905x2rsh-fastfetch-2.47.0 \
  /nix/store/jx3fk4la6ns6g0mjg05q7jvcgfa598dn-fastfetch-2.47.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-422554-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/393kgdmdwfn0i7q9ypz8cdqd7x5sr32y-fastfetch-2.47.0 \
  /nix/store/pdv2hh97m2qarwy7blbs3z8wqpaliz42-fastfetch-2.47.0-man \
  /nix/store/30nsg7xg3cmg4058gv22385q95q8avqq-fastfetch-2.47.0 \
  /nix/store/3shg1rrfvrlkc781bkxagzf20hpm66gc-fastfetch-2.47.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-422554-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1lapcfb1nbv3q1iby67dlxxixq2zpxhx-fastfetch-2.47.0 \
  /nix/store/ipy7glkca6hfhc9al3q17s7cq75kla9n-fastfetch-2.47.0-man \
  /nix/store/yjpp0bd1p6kz22vz78dagcw55dkpnm4l-fastfetch-2.47.0 \
  /nix/store/vwh39ivda465y7qrdkhrjfgiw5854mff-fastfetch-2.47.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
