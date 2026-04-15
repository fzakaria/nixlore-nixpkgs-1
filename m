From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix dylib rpath on darwin
Date: Wed, 15 Apr 2026 01:59:53 +0000
Message-ID: <413053.c4248596233@nixpkgs.nixlore.dev>
In-Reply-To: <413053@nixpkgs.nixlore.dev>
References: <413053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413053#issuecomment-4248596233
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413053`
Commit: `336b25b02980a9494199a218afa435ce939d881f`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 31 packages failed to build:

- alttab
- arftracksat
- i3-balance-workspace
- i3-balance-workspace.dist
- i3a
- i3a.dist
- kitti3
- kitti3.dist
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.sphinxcontrib-wavedrom
- python313Packages.sphinxcontrib-wavedrom.dist
- python313Packages.xcffib
- python313Packages.xcffib.dist
- python313Packages.xpybutil
- python313Packages.xpybutil.dist
- python313Packages.xvfbwrapper
- python313Packages.xvfbwrapper.dist
- python314Packages.i3ipc
- python314Packages.i3ipc.dist
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.sphinxcontrib-wavedrom.dist
- python314Packages.xcffib
- python314Packages.xcffib.dist
- python314Packages.xpybutil
- python314Packages.xpybutil.dist
- python314Packages.xvfbwrapper
- python314Packages.xvfbwrapper.dist
- sway-contrib.inactive-windows-transparency
- xquartz
- xvfb

  :white_check_mark: 15 packages built:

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
- xf86-video-nested
- xinit
- xorg-server
- xorg-server.dev

---

Error logs: `aarch64-darwin`

arftracksat
<pre>In file included from /nix/var/nix/builds/nix-23909-2111619365/source/representation/asset_loader.cpp:1:
/nix/var/nix/builds/nix-23909-2111619365/source/representation/asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
/nix/var/nix/builds/nix-23909-2111619365/source/representation/graphics.cpp:4:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    4 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:247: CMakeFiles/arftracksat.dir/representation/graphics.cpp.o] Error 1
In file included from /nix/var/nix/builds/nix-23909-2111619365/source/representation/graphic_util.cpp:4:
In file included from /nix/var/nix/builds/nix-23909-2111619365/source/representation/graphic_util.hpp:5:
/nix/var/nix/builds/nix-23909-2111619365/source/representation/asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:233: CMakeFiles/arftracksat.dir/representation/graphic_util.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:219: CMakeFiles/arftracksat.dir/representation/asset_loader.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/arftracksat.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

xquartz
<pre>copying path &#x27;/nix/store/kizhbk329yz0p0wss7gnrr020zl9843x-mcpp-2.7.2.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/mbhzzjsgx2vmqi4j0dg5w7qzqxhrf2la-mkfontscale-1.2.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ci4ilxw5k6nx1lvi9iw5zghc2wxn3r6i-xmodmap-1.0.11&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hishpqn87h5601rvd44j2yb4xqrbdfmc-xset-1.2.5&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/a69i2bvxzaqi03l9w3q9as1x76y1vjgs-quartz-wm-1.3.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4f3cpp1sc0h6x7jrrvbi4vyghvsxi94a-xrdb-1.2.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/55vkx485crcws77lr1j67slvvj4g2yzm-xquartz-install&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ah1cpww3kvb0kn00g03qhn9z4w9y4vsl-xterm-407&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/7jbxshz7x1llsyqrrcczm19g6zlbdkdn-fonts.conf&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
substituteStream() in derivation xquartz-21.1.21: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;/nix/store/pllyhnw91bih85ski19cx3g97xyxz1y2-xquartz-21.1.21/bin/startx&#x27;)
substituteStream() in derivation xquartz-21.1.21: WARNING: pattern bindir=/nix/store/gz2hiprz4syjkkj2nlxfixsk7j272zh3-xinit-1.4.4/bin doesn&#x27;t match anything in file &#x27;/nix/store/pllyhnw91bih85ski19cx3g97xyxz1y2-xquartz-21.1.21/bin/startx&#x27;
substituteStream() in derivation xquartz-21.1.21: WARNING: pattern defaultserver=/nix/store/gs6rm5bvsniia047vg6hnk6m7kvr64jj-xorg-server-21.1.21/bin/X doesn&#x27;t match anything in file &#x27;/nix/store/pllyhnw91bih85ski19cx3g97xyxz1y2-xquartz-21.1.21/bin/startx&#x27;
substituteStream() in derivation xquartz-21.1.21: WARNING: pattern eval\ xinit doesn&#x27;t match anything in file &#x27;/nix/store/pllyhnw91bih85ski19cx3g97xyxz1y2-xquartz-21.1.21/bin/startx&#x27;
substitute(): ERROR: file &#x27;/nix/store/pllyhnw91bih85ski19cx3g97xyxz1y2-xquartz-21.1.21/etc/X11/xinit/privileged_startx.d/20-font_cache&#x27; does not exist</pre>

xvfb
<pre>Configuring xorg-config.h using configuration
Configuring xwin-config.h using configuration
Run-time dependency glproto found: YES 1.4.17
Run-time dependency gl found: YES 26.0.4
Dependency glproto found: YES 1.4.17 (cached)
Dependency gl found: YES 26.0.4 (cached)
Library pthread found: YES
Run-time dependency xau found: YES 1.0.12
Run-time dependency presentproto found: YES 1.4
Configuring Xvfb.1 using configuration
Objective-C compiler for the host machine: clang (clang 21.1.8)
Objective-C linker for the host machine: clang ld64 954.16
Checking for function &quot;dispatch_async&quot; : YES
hw/xquartz/meson.build:74: WARNING: Project targets &#x27;&gt;= 0.47.0&#x27; but uses feature introduced in &#x27;0.50.0&#x27;: include_directories kwarg of type string. Use include_directories(&#x27;../../pseudoramiX&#x27;) instead
hw/xquartz/GL/meson.build:1: WARNING: Project targets &#x27;&gt;= 0.47.0&#x27; but uses feature introduced in &#x27;0.50.0&#x27;: include_directories kwarg of type string. Use include_directories(&#x27;..&#x27;) instead
Run-time dependency applewm found: NO (tried pkgconfig and framework)

hw/xquartz/pbproxy/meson.build:11:17: ERROR: Dependency &quot;applewm&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/var/nix/builds/nix-20187-3174041406/xorg-server-21.1.21/build/meson-logs/meson-log.txt</pre>
