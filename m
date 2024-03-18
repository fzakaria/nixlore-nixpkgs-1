From: "BuyMyMojo" <BuyMyMojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: LWJGL fails to locate libGL.so
Date: Mon, 18 Mar 2024 07:38:24 +0000
Message-ID: <267463.c2003109735@nixpkgs.nixlore.dev>
In-Reply-To: <267463@nixpkgs.nixlore.dev>
References: <267463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267463#issuecomment-2003109735
X-GitHub-Login: BuyMyMojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume `/run/opengl-driver/lib` has a libGL.so.1?

for some reason it doesn't.

opengl is enabled in my nix config and it can be found in a few packages but it's not in that folder.

```
nix-locate --top-level libGL.so
xorg_sys_opengl.out                                   0 s /nix/store/bgc2i48cw8h6qwg8rnqnvimn84gihvby-xorg-sys-opengl-3/lib/libGL.so.1
kdePackages.full.out                                  0 s /nix/store/fln9mp6fi4mzws2r7rjla37qgfhnjhqb-qt-full-6.6.2/lib/libGL.so
kdePackages.full.out                                  0 s /nix/store/fln9mp6fi4mzws2r7rjla37qgfhnjhqb-qt-full-6.6.2/lib/libGL.so.1
kdePackages.full.out                                  0 s /nix/store/fln9mp6fi4mzws2r7rjla37qgfhnjhqb-qt-full-6.6.2/lib/libGL.so.1.7.0
primusLib.out                                         0 s /nix/store/1wqy0l5lh5dczdh6pchp4lc88a56s67i-primus-lib-unstable-2015-04-28/lib/libGL.so
primusLib.out                                   389,840 x /nix/store/1wqy0l5lh5dczdh6pchp4lc88a56s67i-primus-lib-unstable-2015-04-28/lib/libGL.so.1
libglvnd.out                                          0 s /nix/store/lhini9076xf583b975fdd4wdy9kd8zdi-libglvnd-1.7.0/lib/libGL.so
libglvnd.out                                          0 s /nix/store/lhini9076xf583b975fdd4wdy9kd8zdi-libglvnd-1.7.0/lib/libGL.so.1
libglvnd.out                                    740,448 x /nix/store/lhini9076xf583b975fdd4wdy9kd8zdi-libglvnd-1.7.0/lib/libGL.so.1.7.0
```
