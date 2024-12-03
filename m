From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman-desktop: 1.13.2 -> 1.15.0
Date: Tue, 03 Dec 2024 15:07:08 +0000
Message-ID: <361460.c2514829489@nixpkgs.nixlore.dev>
In-Reply-To: <361460@nixpkgs.nixlore.dev>
References: <361460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361460#issuecomment-2514829489
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361460`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- podman-desktop

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- podman-desktop

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- podman-desktop

---

On Linux build of nixpkgs-review is failed with following
```
copying path '/nix/store/8zrk1a1p2gq8g7r5bh1f2asbf3a4b5rm-electron-33.0.2' from 'https://cache.nixos.org/'...
error: hash mismatch in fixed-output derivation '/nix/store/xq1bg197mw0a0gr1k06xfr405d03fsg3-podman-desktop-pnpm-deps.drv':
         specified: sha256-f7LDfKMPaVRtgvZLFz2JePXd45JBdBCNQR/Ch6VaBKU=
            got:    sha256-bbfyEpDj85HGC3fNLY2to2nKdldbefklJjWGpAYdSdw=
error: 1 dependencies of derivation '/nix/store/x624p5djj5dmk80dwi1al29a85q4iwdx-podman-desktop-1.14.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5qgcsj4fb00zg5cgxw9cziik6rq4m306-review-shell.drv' failed to build
1 package failed to build:
podman-desktop
```
