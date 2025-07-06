From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.1 -> 1.2.2
Date: Sun, 06 Jul 2025 21:24:28 +0000
Message-ID: <423016.c3042660628@nixpkgs.nixlore.dev>
In-Reply-To: <423016@nixpkgs.nixlore.dev>
References: <423016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423016#issuecomment-3042660628
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423016`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16103264747

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423016-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w0257kc0xkc8f3hfy9pibin15w6x2fck-du-dust-1.2.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423016-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2724padqipfidn6ycx0wr3b906jmsz3z-du-dust-1.2.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-423016-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nl8pb35bmn53w9kk3kzv3ia29f1w5mn9-du-dust-1.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dust

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dust
