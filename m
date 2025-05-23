From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dust: enable tests, modernize, adopt
Date: Fri, 23 May 2025 23:02:02 +0000
Message-ID: <410212.c2905994127@nixpkgs.nixlore.dev>
In-Reply-To: <410212@nixpkgs.nixlore.dev>
References: <410212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410212#issuecomment-2905994127
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410212`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15220559365

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410212-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mw86inyx45ji05j8vp56q7v4169fsv9q-du-dust-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410212-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9lngff0w9vx0623mw1xyry3pvkqvzygl-du-dust-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410212-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vqirw5n7bj4yrn9jd1i8y43y8zfpq1aa-du-dust-1.2.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-linux` (sandbox = true)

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
