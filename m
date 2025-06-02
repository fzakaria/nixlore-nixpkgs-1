From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix dylib rpath on darwin
Date: Mon, 02 Jun 2025 03:26:42 +0000
Message-ID: <413053.c2928567074@nixpkgs.nixlore.dev>
In-Reply-To: <413053@nixpkgs.nixlore.dev>
References: <413053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413053#issuecomment-2928567074
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413053`
Commit: `c2b0a17eece221531df9a70fa7d66174202f7812`

---
### `x86_64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 1 package failed to build:

- xquartz

  :white_check_mark: 13 packages built:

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

---

Error logs: `x86_64-darwin`

xquartz
<pre>Running phase: unpackPhase
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
substituteStream() in derivation xquartz-21.1.16: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/2bs4j034if11pvzr6zqwjr8h75fq5134-xquartz-21.1.16/bin/startx')
substituteStream() in derivation xquartz-21.1.16: WARNING: pattern /nix/store/bw25pilv45y83yn0m48dlgaj9iiixj40-xorg-server-21.1.16 doesn't match anything in file '/nix/store/2bs4j034if11pvzr6zqwjr8h75fq5134-xquartz-21.1.16/bin/startx'
substitute(): ERROR: file '/nix/store/2bs4j034if11pvzr6zqwjr8h75fq5134-xquartz-21.1.16/etc/X11/xinit/privileged_startx.d/20-font_cache' does not exist</pre>
