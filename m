From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.29.4 -> 3.30.0
Date: Thu, 30 Jan 2025 18:59:32 +0000
Message-ID: <378045.c2625330532@nixpkgs.nixlore.dev>
In-Reply-To: <378045@nixpkgs.nixlore.dev>
References: <378045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378045#issuecomment-2625330532
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378045`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13058935477

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378045-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bn47vkknagavdp4fbj5scpgd9r5v5145-sydbox-3.30.0 \
  /nix/store/pm8nf0xwl5qcdwp45cy4kvim2zi425f6-sydbox-3.30.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378045-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v85s6s6ys691d56i4fznmyv5fmn3fknw-sydbox-3.30.0 \
  /nix/store/wh550bd6z31xkrmcqhmg452npx8h0hm3-sydbox-3.30.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sydbox
- sydbox.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sydbox
- sydbox.man
