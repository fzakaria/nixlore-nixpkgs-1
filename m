From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warehouse: init at 2.0.2
Date: Wed, 26 Mar 2025 18:16:45 +0000
Message-ID: <393407.c2755375240@nixpkgs.nixlore.dev>
In-Reply-To: <393407@nixpkgs.nixlore.dev>
References: <393407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393407#issuecomment-2755375240
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 393407`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14090502938

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393407-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qd7394hfq4gad86i64kywzghz9rq5an6-flatpak-xdg-utils-1.0.6 \
  /nix/store/ax1y9ynkx5cwxgkjagpfmql6q8abs9hj-warehouse-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393407-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jvv8mk01m8b7fvk70m1y6pjhm5z240ya-flatpak-xdg-utils-1.0.6 \
  /nix/store/7i3y8992rw3ga5xk8acmd2r3213lr84r-warehouse-2.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- flatpak-xdg-utils
- warehouse

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- flatpak-xdg-utils
- warehouse
