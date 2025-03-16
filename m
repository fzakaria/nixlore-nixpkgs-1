From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-stakeholder: init at 0-unstable-2025-03-15
Date: Sun, 16 Mar 2025 00:05:46 +0000
Message-ID: <390236.c2727070798@nixpkgs.nixlore.dev>
In-Reply-To: <390236@nixpkgs.nixlore.dev>
References: <390236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390236#issuecomment-2727070798
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390236`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13877818905

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390236-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/36kpqva62qsvdrc0mdmj4wagwcjfavxs-rust-stakeholder-0-unstable-2025-03-15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390236-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4lrajjcp6qapsk7nyr7ivxs08hakcfwr-rust-stakeholder-0-unstable-2025-03-15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390236-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1qbzgj1p91cm9bxgxzhqcyng10h5i32d-rust-stakeholder-0-unstable-2025-03-15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390236-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2vm674izgf0ncszcwx9xmhnhpx41w97w-rust-stakeholder-0-unstable-2025-03-15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rust-stakeholder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rust-stakeholder

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- rust-stakeholder

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rust-stakeholder
