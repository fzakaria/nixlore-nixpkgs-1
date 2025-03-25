From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: Install shell completion
Date: Tue, 25 Mar 2025 16:35:55 +0000
Message-ID: <393103.c2751866559@nixpkgs.nixlore.dev>
In-Reply-To: <393103@nixpkgs.nixlore.dev>
References: <393103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393103#issuecomment-2751866559
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 393103`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14064970294

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393103-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j7n0s53mwfyi007x36bk16b1024aq4k4-mcap-cli-0.0.46
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393103-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w4nw3kbmjiaa2biqr84p6acqbjyn6fqa-mcap-cli-0.0.46
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393103-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jsi57p1ar9y15swi13rynkrrxwgbsyfd-mcap-cli-0.0.46
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393103-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5nvhha6z9xsj8q6ysqy278v7vy80jc0g-mcap-cli-0.0.46
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mcap-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mcap-cli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- mcap-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- mcap-cli
