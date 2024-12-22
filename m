From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] opencascade-occt: fix compilation on darwin
Date: Sun, 22 Dec 2024 12:15:51 +0000
Message-ID: <366613.c2558435997@nixpkgs.nixlore.dev>
In-Reply-To: <366613@nixpkgs.nixlore.dev>
References: <366613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366613#issuecomment-2558435997
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366613`

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- exhibit
- f3d
- f3d.man
- f3d_egl
- f3d_egl.man
- gmsh
- librepcb
- octavePackages.bim
- octavePackages.msh
- opencascade-occt
- python311Packages.f3d
- python311Packages.f3d.man
- python311Packages.f3d_egl
- python311Packages.f3d_egl.man
- python311Packages.fipy
- python311Packages.fipy.dist
- python311Packages.gmsh
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.f3d_egl
- python312Packages.f3d_egl.man
- python312Packages.gmsh

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- f3d
- f3d_egl
- python311Packages.f3d
- python311Packages.f3d_egl
- python312Packages.f3d
- python312Packages.f3d_egl

  :white_check_mark: 6 packages built:

- gmsh
- octavePackages.bim
- octavePackages.msh
- opencascade-occt
- python311Packages.gmsh
- python312Packages.gmsh

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- f3d_egl
- python311Packages.f3d_egl
- python312Packages.f3d_egl

  :white_check_mark: 9 packages built:

- f3d
- gmsh
- octavePackages.bim
- octavePackages.msh
- opencascade-occt
- python311Packages.f3d
- python311Packages.gmsh
- python312Packages.f3d
- python312Packages.gmsh
