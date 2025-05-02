From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: fix build on Darwin
Date: Fri, 02 May 2025 13:00:12 +0000
Message-ID: <403523.r2811953809@nixpkgs.nixlore.dev>
In-Reply-To: <403523@nixpkgs.nixlore.dev>
References: <403523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403523#pullrequestreview-2811953809
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403523`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- collectd
- glasgow
- glasgow.dist
- libfx2 (python312Packages.fx2)
- libfx2.dist (python312Packages.fx2.dist)
- libsigrok
- pulseview
- python312Packages.sigrok
- python313Packages.fx2
- python313Packages.fx2.dist
- python313Packages.sigrok
- sdcc
- sdcc.doc
- sdcc.man
- sigrok-cli
- sigrok-firmware-fx2lafw
- smuview

---
### `x86_64-darwin`

  :white_check_mark: 16 packages built:

- glasgow
- glasgow.dist
- libfx2 (python312Packages.fx2)
- libfx2.dist (python312Packages.fx2.dist)
- libsigrok
- pulseview
- python312Packages.sigrok
- python313Packages.fx2
- python313Packages.fx2.dist
- python313Packages.sigrok
- sdcc
- sdcc.doc
- sdcc.man
- sigrok-cli
- sigrok-firmware-fx2lafw
- smuview

---
### `aarch64-darwin`

  :white_check_mark: 16 packages built:

- glasgow
- glasgow.dist
- libfx2 (python312Packages.fx2)
- libfx2.dist (python312Packages.fx2.dist)
- libsigrok
- pulseview
- python312Packages.sigrok
- python313Packages.fx2
- python313Packages.fx2.dist
- python313Packages.sigrok
- sdcc
- sdcc.doc
- sdcc.man
- sigrok-cli
- sigrok-firmware-fx2lafw
- smuview

Reviewed-by: matteo-pacini <matteo-pacini@users.noreply.github.com>
