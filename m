From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix dylib rpath on darwin
Date: Wed, 20 Aug 2025 01:51:19 +0000
Message-ID: <413053.c3203863369@nixpkgs.nixlore.dev>
In-Reply-To: <413053@nixpkgs.nixlore.dev>
References: <413053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413053#issuecomment-3203863369
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413053`
Commit: `77458cd405d28f45b61aa8ddca6ce6a458ebd477`

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 2 packages failed to build:

- bionic-translation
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

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 1 package failed to build:

- bionic-translation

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
<pre>copying path '/nix/store/y39czvwaz650v2p7m9dhipzbvpdn544l-libXaw-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/4yl8d9awfv9czi3b6djdvxzdkbjhhl20-mcpp-2.7.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fhaq9g0m5kbdyygbz4spl0q5ss5r8yhh-mkfontscale-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/cn5ycrl3n4byl9gkfcrr4a50ailjd36h-xmodmap-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/bf42xpmaynr3acjbf6f67n90qp7m45fd-xset-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/da8qiap9k1fsixa2qhyzmn4d4ja08sz2-quartz-wm-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7yxldgz1jj9bsb7avpg0vczdvw7d0rv1-xterm-401' from 'https://cache.nixos.org'...
copying path '/nix/store/2s1ynvzzm4iv73arpi0dj95fpjl68mrx-xrdb-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dy4fk2w1xzw47g6kd9dhf591cinwkx9f-xquartz-install' from 'https://cache.nixos.org'...
copying path '/nix/store/7mvqia5m1mrhvz3d1mm2w50ln04plpsr-fonts.conf' from 'https://cache.nixos.org'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
substituteStream() in derivation xquartz-21.1.18: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/j27jjsizpv1b1lpk6160l2r9qb5mjwph-xquartz-21.1.18/bin/startx')
substituteStream() in derivation xquartz-21.1.18: WARNING: pattern bindir=/nix/store/jq2mvzr8qdd4hckldrvxga91s9ld82bs-xinit-1.4.4/bin doesn't match anything in file '/nix/store/j27jjsizpv1b1lpk6160l2r9qb5mjwph-xquartz-21.1.18/bin/startx'
substituteStream() in derivation xquartz-21.1.18: WARNING: pattern defaultserver=/nix/store/19v5d910vf4xph5h80qfha747gj5wkys-xorg-server-21.1.18/bin/X doesn't match anything in file '/nix/store/j27jjsizpv1b1lpk6160l2r9qb5mjwph-xquartz-21.1.18/bin/startx'
substituteStream() in derivation xquartz-21.1.18: WARNING: pattern eval\ xinit doesn't match anything in file '/nix/store/j27jjsizpv1b1lpk6160l2r9qb5mjwph-xquartz-21.1.18/bin/startx'
substitute(): ERROR: file '/nix/store/j27jjsizpv1b1lpk6160l2r9qb5mjwph-xquartz-21.1.18/etc/X11/xinit/privileged_startx.d/20-font_cache' does not exist</pre>
