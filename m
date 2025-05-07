From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] carapace-bridge 1.2.7 -> 1.2.9; carapace: 1.3.0 -> 1.3.1; modernize
Date: Wed, 07 May 2025 11:24:33 +0000
Message-ID: <404674.c2858205697@nixpkgs.nixlore.dev>
In-Reply-To: <404674@nixpkgs.nixlore.dev>
References: <404674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404674#issuecomment-2858205697
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404674`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14881967551

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404674-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xvm7bkvgvyqjfwl56da2vf4jccd9jmgp-carapace-bridge-1.2.9 \
  /nix/store/khp0dn4qh87sh3a5b0c3kag6hcfgvzzk-carapace-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404674-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9if5j86bax7ql4vrmvlmn08sf5bs5sa0-carapace-1.3.1 \
  /nix/store/6q38c43iarc2b116byzcpx9j28nclvl3-carapace-bridge-1.2.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-404674-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j0xf6wn3h1sf456kx0vq7y1iwld3x8kf-carapace-1.3.1 \
  /nix/store/kggcwlx2h07dzadz0cx6hzyir8zy0inh-carapace-bridge-1.2.9
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- carapace
- carapace-bridge

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- carapace
- carapace-bridge

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- carapace
- carapace-bridge

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- carapace
- carapace-bridge
