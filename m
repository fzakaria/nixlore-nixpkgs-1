From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.15.0-rc.1 -> 0.15.0-rc.2
Date: Tue, 01 Apr 2025 19:33:40 +0000
Message-ID: <395254.c2770492239@nixpkgs.nixlore.dev>
In-Reply-To: <395254@nixpkgs.nixlore.dev>
References: <395254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395254#issuecomment-2770492239
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 395254`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14203991508

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395254-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wixjgjc57djkrnq14j1wb3xsfiz16kkx-uiua-0.15.0-rc.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395254-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n2zy1k03knk5krqliiphszd9x7fad0sn-uiua-0.15.0-rc.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395254-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2h6nrym51f9bxf8fygvzz8vxvsy8wzvx-uiua-0.15.0-rc.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395254-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fyabg08qi746iz1s9iprb212cgdpzk1v-uiua-0.15.0-rc.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- uiua-unstable
