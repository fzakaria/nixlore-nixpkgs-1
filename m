From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix dylib rpath on darwin
Date: Mon, 02 Jun 2025 01:10:36 +0000
Message-ID: <413053.c2928268777@nixpkgs.nixlore.dev>
In-Reply-To: <413053@nixpkgs.nixlore.dev>
References: <413053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413053#issuecomment-2928268777
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413053`
Commit: `0d82552aa74fff45967a67ce153b3e6a91203145`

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

Error logs: `x86_64-darwin`

xquartz
<pre>copying path '/nix/store/i0szrw06rzy0iwxlsg77whj0ss5iqgsy-font-misc-misc-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/3906chx18iwg9yzf1p986zcmw8hirsaa-liberation-fonts-2.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/549sjhbmwxzy7b0y80nf7f25n4vsw3k9-ttf-bitstream-vera-1.10' from 'https://cache.nixos.org'...
copying path '/nix/store/cg4bl5cghkw11clsnllk9wb9gm12ll8g-xquartz-system-fonts' from 'https://cache.nixos.org'...
copying path '/nix/store/j808ykr46fpy0akac7q9l84lzqj9793b-libXaw-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/28qq4rzlj0a8jfyy7dzx2hdvilql2bir-mkfontscale-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/m2qf2arilrlyv898wa7x3cx8rr5zwia4-quartz-wm-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zgz6dnz12qljl49avnk8sa3fic6sfwnm-xmodmap-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/2qy6z5pa3q2kf3yhs4v8z8iqnjfj391j-xquartz-install' from 'https://cache.nixos.org'...
copying path '/nix/store/yklcnq5cl35xg2jysh9yk8v5kjh5bf6y-xset-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/mxa0qb1iaryr9nyr7wrxzmfrqavcic2j-xterm-397' from 'https://cache.nixos.org'...
copying path '/nix/store/cqqyqf676sjzlzpaldfs4zx18ymmbnyj-fonts.conf' from 'https://cache.nixos.org'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
substituteStream() in derivation xquartz-21.1.16: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/2s2lr0hn4fqfjb5jxqx93k7hzy6jz8m5-xquartz-21.1.16/bin/startx')
substituteStream() in derivation xquartz-21.1.16: WARNING: pattern /nix/store/qpr0rrp808lf4yqa9pgfwnl6xlihyqhf-xorg-server-21.1.16 doesn't match anything in file '/nix/store/2s2lr0hn4fqfjb5jxqx93k7hzy6jz8m5-xquartz-21.1.16/bin/startx'
substitute(): ERROR: file '/nix/store/2s2lr0hn4fqfjb5jxqx93k7hzy6jz8m5-xquartz-21.1.16/etc/X11/xinit/privileged_startx.d/20-font_cache' does not exist</pre>

---

Error logs: `aarch64-darwin`

xquartz
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
substituteStream() in derivation xquartz-21.1.16: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/mlv06fpp6bjz681xpnmm6ic3jf52ji8a-xquartz-21.1.16/bin/startx')
substituteStream() in derivation xquartz-21.1.16: WARNING: pattern /nix/store/6pyqc5b37zq54fnnw5zi2bb51b3vy0sf-xorg-server-21.1.16 doesn't match anything in file '/nix/store/mlv06fpp6bjz681xpnmm6ic3jf52ji8a-xquartz-21.1.16/bin/startx'
substitute(): ERROR: file '/nix/store/mlv06fpp6bjz681xpnmm6ic3jf52ji8a-xquartz-21.1.16/etc/X11/xinit/privileged_startx.d/20-font_cache' does not exist</pre>
