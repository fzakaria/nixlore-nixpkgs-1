From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.5.26 -> 2025.6.1
Date: Mon, 02 Jun 2025 23:12:26 +0000
Message-ID: <413403.c2932826295@nixpkgs.nixlore.dev>
In-Reply-To: <413403@nixpkgs.nixlore.dev>
References: <413403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413403#issuecomment-2932826295
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413403`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15404567602

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413403-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/33n7770bp0a246lhr73mqvzza1x252ag-olivetin-2025.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413403-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8y24fw2rclgfs913i8skaqhv7ii4czap-olivetin-2025.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-413403-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8kfgnkgc0l3lqw0iwlg56gbv1h7xn02m-olivetin-2025.6.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin
