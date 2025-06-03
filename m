From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix dylib rpath on darwin
Date: Tue, 03 Jun 2025 00:12:17 +0000
Message-ID: <413053.c2932954684@nixpkgs.nixlore.dev>
In-Reply-To: <413053@nixpkgs.nixlore.dev>
References: <413053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413053#issuecomment-2932954684
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413053`
Commit: `1894390863ffbd9726fcb00df242221d9df214b7`

---
### `x86_64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :white_check_mark: 14 packages built:

- fox
- freeglut
- freeglut.dev
- mesa (libGLX)
- mesa.dev (libGLX.dev)
- magic-vlsi
- mesa_glu
- mesa_glu.dev
- spacenav-cube-example
- tests.pkg-config.defaultPkgConfigPackages.glut
- unixbench
- xorg.xinit
- xorg.xorgserver
- xquartz

---
### `aarch64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :white_check_mark: 14 packages built:

- fox
- freeglut
- freeglut.dev
- mesa (libGLX)
- mesa.dev (libGLX.dev)
- magic-vlsi
- mesa_glu
- mesa_glu.dev
- spacenav-cube-example
- tests.pkg-config.defaultPkgConfigPackages.glut
- unixbench
- xorg.xinit
- xorg.xorgserver
- xquartz
