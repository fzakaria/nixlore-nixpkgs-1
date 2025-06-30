From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: 0.10.0 -> 0.11.0
Date: Mon, 30 Jun 2025 16:09:27 +0000
Message-ID: <421279.c3019797931@nixpkgs.nixlore.dev>
In-Reply-To: <421279@nixpkgs.nixlore.dev>
References: <421279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421279#issuecomment-3019797931
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421279`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15977548849

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421279-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5i0iq4z8z5h9263gs7hvvmn0gv7sxcsh-mergiraf-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421279-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sksrk1xfrrnhcpng3b862jkd3nc7j71n-mergiraf-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-421279-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wvk8irqrvdyyc7krmj9mc7v51ldd50zy-mergiraf-0.11.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf
