From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: 2.3.3 -> 2.3.4
Date: Thu, 30 Jan 2025 19:10:41 +0000
Message-ID: <378048.c2625354179@nixpkgs.nixlore.dev>
In-Reply-To: <378048@nixpkgs.nixlore.dev>
References: <378048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378048#issuecomment-2625354179
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378048`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13058313825

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378048-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q4fg2wc51xa8sqvp39lhhzkq228ax3xc-gitbutler-0.14.4 \
  /nix/store/lhy1jiwsdm37difvzjk1wvfai12vs37g-modrinth-app-unwrapped-0.9.0 \
  /nix/store/9i81zzlwimhydrpjddkk94r7pryrlmjm-modrinth-app-0.9.0 \
  /nix/store/rxkz6ji27pkbwr9kjcp3hcd5f5ki11bl-turbo-unwrapped-2.3.4 \
  /nix/store/x03lwha864j1ri63aa6r0bbfd6k7l5m6-turbo-2.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378048-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vc1d6d6bh8xgdxi5rsnbhyi5pz5jnl6i-gitbutler-0.14.4 \
  /nix/store/dln24wr6wpwchrkwmf8z3b8lkd4h7c7b-turbo-2.3.4 \
  /nix/store/b58q3vshg8clr7ryjal7w1n6lxmycx0q-turbo-unwrapped-2.3.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378048-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/srg9wi5wcmanbrgvhkz2qv5xfayaaa97-gitbutler-0.14.4 \
  /nix/store/jbjg670zphsycjipabc43chmzrqykwaz-modrinth-app-unwrapped-0.9.0 \
  /nix/store/5jv3rd1v5p62wsy8q3q3rs1bsn4i2l5b-modrinth-app-0.9.0 \
  /nix/store/danf71664n97fdkc4f37bzavm6q0dgjd-turbo-unwrapped-2.3.4 \
  /nix/store/s3y3hj81fyfbhkiz35pm6slknv4pcwsi-turbo-2.3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378048-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fjwzk8cpch0y9afd12nj6854n7inayhk-gitbutler-0.14.4 \
  /nix/store/lqk9hf2rcp62c4w5g67rwg9jhp4qiwhn-modrinth-app-0.9.0 \
  /nix/store/lkbbcngzfbxhg35px4rvfc4rylvh9m24-modrinth-app-unwrapped-0.9.0 \
  /nix/store/w4qb7c0np2lhcxgqv3bjzbdd77av19rc-turbo-2.3.4 \
  /nix/store/qlddj231qv8l4hggvmicl3hc699qkqjv-turbo-unwrapped-2.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- turbo
- turbo-unwrapped

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- modrinth-app
- modrinth-app-unwrapped

  :white_check_mark: 3 packages built:

- gitbutler
- turbo
- turbo-unwrapped

---
### `x86_64-darwin`

  :white_check_mark: 5 packages built:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- turbo
- turbo-unwrapped

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- turbo
- turbo-unwrapped
