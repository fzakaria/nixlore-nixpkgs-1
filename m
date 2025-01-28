From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix some substituteAll / replace with replaceVars
Date: Tue, 28 Jan 2025 19:12:48 +0000
Message-ID: <376792.c2619852976@nixpkgs.nixlore.dev>
In-Reply-To: <376792@nixpkgs.nixlore.dev>
References: <376792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376792#issuecomment-2619852976
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376792`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tengine

  :white_check_mark: 14 packages built:

- flatpak-builder
- flatpak-builder.doc (flatpak-builder.doc.doc ,flatpak-builder.doc.installedTests ,flatpak-builder.doc.man)
- flatpak-builder.installedTests (flatpak-builder.installedTests.doc ,flatpak-builder.installedTests.installedTests ,flatpak-builder.installedTests.man)
- flatpak-builder.man (flatpak-builder.man.doc ,flatpak-builder.man.installedTests ,flatpak-builder.man.man)
- gradle
- nginx
- nginx.doc (nginx.doc.doc)
- oh-my-fish
- openresty
- openresty.doc (openresty.doc.doc)
- python3Packages.mat2
- python3Packages.mat2.dist (python3Packages.mat2.dist.dist)
- python3Packages.triton
- python3Packages.triton.dist (python3Packages.triton.dist.dist)

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tengine

  :white_check_mark: 8 packages built:

- gradle
- nginx
- nginx.doc (nginx.doc.doc)
- oh-my-fish
- openresty
- openresty.doc (openresty.doc.doc)
- python3Packages.mat2
- python3Packages.mat2.dist (python3Packages.mat2.dist.dist)

---

`tengine` already fails to build on master.
