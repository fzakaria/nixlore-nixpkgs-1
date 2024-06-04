From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: Make it more intuitive to disable mlimgloader
Date: Tue, 04 Jun 2024 15:39:15 +0000
Message-ID: <316949.c2147849208@nixpkgs.nixlore.dev>
In-Reply-To: <316949@nixpkgs.nixlore.dev>
References: <316949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316949#issuecomment-2147849208
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
...
../../../libtool --mode=link gcc  mlterm-menu.o  -I../../../baselib/include -g -O2  -I/nix/store/m1v13sqd0h9qfvynrj20aqx17d5chkin-gtk+3-3.24.41-dev/include/gtk-3.0 -I/nix/store/p9lrs6dpfczcmms0dawplqqiiymmi97w-at-spi2-core-2.52.0-dev/include/atk-1.0 -I/nix/store/gdr1ghkakyjfdj8bc6n0virwllm4zpwz-glib-2.80.2-dev/include -I/nix/store/gdr1ghkakyjfdj8bc6n0virwllm4zpwz-glib-2.80.2-dev/include/glib-2.0 -I/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/glib-2.0/include -I/nix/store/ljrz822j7b6db3jnmw1jiafgrm8armcw-cairo-1.18.0-dev/include/cairo -I/nix/store/a6yfhfzpmvz8v73796djqk811p4b6wan-freetype-2.13.2-dev/include/freetype2 -I/nix/store/a6yfhfzpmvz8v73796djqk811p4b6wan-freetype-2.13.2-dev/include -I/nix/store/gx938f6w31a0alyqm81c6fp70br4xqqy-gdk-pixbuf-2.42.11-dev/include/gdk-pixbuf-2.0 -I/nix/store/gqkw1wn30p059dd1qzip7iz8zf810rx6-pango-1.52.2-dev/include/pango-1.0 -I/nix/store/jngq41iw8s1lxmrfxj66jyq9b10a4grd-harfbuzz-8.4.0-dev/include/harfbuzz -DSYSCONFDIR=\"/nix/store/xhv9rbkdw0mhzabn0y0l37vi324q4vy3-mlterm-3.9.3/etc\" -o mlterm-menu   -L/nix/store/6pzxmb82pda01y6zxncdmmp7lhafb75h-gtk+3-3.24.41/lib -L/nix/store/6rigmq2ycbpgywmq9jjyhdr6vs8k8h8x-at-spi2-core-2.52.0/lib -L/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib -L/nix/store/b9f9c4ml2k6fg0pgc80d9y4a6byqflmp-cairo-1.18.0/lib -L/nix/store/k2fmr13zj9rhkr29axhkaizjqn1llxaz-gdk-pixbuf-2.42.11/lib -L/nix/store/7ammyzfh4i39dqxj3v0rxs21crrxp4nb-pango-1.52.2/lib -L/nix/store/d8sw2gwfjkhigipm6jiqsgknxpjzdzrz-harfbuzz-8.4.0/lib -lgtk-3 -lgdk-3 -lz -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0
libtool: link: gcc mlterm-menu.o -I../../../baselib/include -g -O2 -I/nix/store/m1v13sqd0h9qfvynrj20aqx17d5chkin-gtk+3-3.24.41-dev/include/gtk-3.0 -I/nix/store/p9lrs6dpfczcmms0dawplqqiiymmi97w-at-spi2-core-2.52.0-dev/include/atk-1.0 -I/nix/store/gdr1ghkakyjfdj8bc6n0virwllm4zpwz-glib-2.80.2-dev/include -I/nix/store/gdr1ghkakyjfdj8bc6n0virwllm4zpwz-glib-2.80.2-dev/include/glib-2.0 -I/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/glib-2.0/include -I/nix/store/ljrz822j7b6db3jnmw1jiafgrm8armcw-cairo-1.18.0-dev/include/cairo -I/nix/store/a6yfhfzpmvz8v73796djqk811p4b6wan-freetype-2.13.2-dev/include/freetype2 -I/nix/store/a6yfhfzpmvz8v73796djqk811p4b6wan-freetype-2.13.2-dev/include -I/nix/store/gx938f6w31a0alyqm81c6fp70br4xqqy-gdk-pixbuf-2.42.11-dev/include/gdk-pixbuf-2.0 -I/nix/store/gqkw1wn30p059dd1qzip7iz8zf810rx6-pango-1.52.2-dev/include/pango-1.0 -I/nix/store/jngq41iw8s1lxmrfxj66jyq9b10a4grd-harfbuzz-8.4.0-dev/include/harfbuzz -DSYSCONFDIR=\"/nix/store/xhv9rbkdw0mhzabn0y0l37vi324q4vy3-mlterm-3.9.3/etc\" -o mlterm-menu  -L/nix/store/6pzxmb82pda01y6zxncdmmp7lhafb75h-gtk+3-3.24.41/lib -L/nix/store/6rigmq2ycbpgywmq9jjyhdr6vs8k8h8x-at-spi2-core-2.52.0/lib -L/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib -L/nix/store/b9f9c4ml2k6fg0pgc80d9y4a6byqflmp-cairo-1.18.0/lib -L/nix/store/k2fmr13zj9rhkr29axhkaizjqn1llxaz-gdk-pixbuf-2.42.11/lib -L/nix/store/7ammyzfh4i39dqxj3v0rxs21crrxp4nb-pango-1.52.2/lib -L/nix/store/d8sw2gwfjkhigipm6jiqsgknxpjzdzrz-harfbuzz-8.4.0/lib -lgtk-3 -lgdk-3 -lz -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0
/nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: mlterm-menu.o: in function `create_menu':
/build/source/contrib/tool/mlterm-menu/mlterm-menu.c:84:(.text+0x60d): undefined reference to `bl_get_user_rc_path'
/nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: /build/source/contrib/tool/mlterm-menu/mlterm-menu.c:88:(.text+0x638): undefined reference to `bl_get_sys_rc_path'
/nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: mlterm-menu.o: in function `main':
/build/source/contrib/tool/mlterm-menu/mlterm-menu.c:65:(.text.startup+0x2c): undefined reference to `bl_set_sys_conf_dir'
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:57: mlterm-menu] Error 1
make[1]: Leaving directory '/build/source/contrib/tool/mlterm-menu'
make: *** [Makefile:8: all] Error 2
```
