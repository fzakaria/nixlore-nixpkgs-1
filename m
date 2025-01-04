From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy{27,310}: 7.3.12 -> 7.3.17
Date: Sat, 04 Jan 2025 13:01:37 +0000
Message-ID: <370527.c2571281868@nixpkgs.nixlore.dev>
In-Reply-To: <370527@nixpkgs.nixlore.dev>
References: <370527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370527#issuecomment-2571281868
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fbpanel logs
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4q5fjx870sjv4i190l48hhm25cgcmr44-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
configure flags: --prefix=/nix/store/2dbq6vhz7rx6ly9bd6hsahnmw4s8s3zl-fbpanel-7.0
Created config.mk
Created config.h
Configuration:
  Sound plugin:  no
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash V=1
make -S -C data 
make[1]: Entering directory '/build/source/data'
make -S -C config 
make[2]: Entering directory '/build/source/data/config'
 TEXT   default
../../repl.py < default.in > default
 TEXT   pager
../../repl.py < pager.in > pager
make[2]: Leaving directory '/build/source/data/config'
make -S -C images 
make[2]: Entering directory '/build/source/data/images'
make[2]: Leaving directory '/build/source/data/images'
make -S -C man 
make[2]: Entering directory '/build/source/data/man'
 TEXT   fbpanel.1
../../repl.py < fbpanel.1.in > fbpanel.1
make[2]: Leaving directory '/build/source/data/man'
make[1]: Leaving directory '/build/source/data'
make -S -C exec 
make[1]: Entering directory '/build/source/exec'
 TEXT   make_profile
../repl.py < make_profile.in > make_profile
make[1]: Leaving directory '/build/source/exec'
make -S -C panel 
make[1]: Entering directory '/build/source/panel'
 CC     panel/bg.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o bg.o bg.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33[m[K,
                 from [01m[Kbg.h:37[m[K,
                 from [01m[Kbg.c:34[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[Kbg.c:28[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTimeVal[m[K' is deprecated: Use 'GDateTime' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |   [01;35m[KGTimeVal[m[K last_popdown;
      |   [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/galloca.h:34[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:32[m[K,
                 from [01m[Kbg.c:27[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtypes.h:580:8:[m[K [01;36m[Knote: [m[Kdeclared here
  580 | struct [01;36m[K_GTimeVal[m[K
      |        [01;36m[K^~~~~~~~~[m[K
sed -i -e 's/\s\/\S\+/ /g' bg.d
 CC     panel/ev.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o ev.o ev.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33[m[K,
                 from [01m[Kev.h:37[m[K,
                 from [01m[Kev.c:34[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[Kev.c:28[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTimeVal[m[K' is deprecated: Use 'GDateTime' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |   [01;35m[KGTimeVal[m[K last_popdown;
      |   [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/galloca.h:34[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:32[m[K,
                 from [01m[Kev.c:27[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtypes.h:580:8:[m[K [01;36m[Knote: [m[Kdeclared here
  580 | struct [01;36m[K_GTimeVal[m[K
      |        [01;36m[K^~~~~~~~~[m[K
sed -i -e 's/\s\/\S\+/ /g' ev.d
 CC     panel/gconf.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o gconf.o gconf.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33[m[K,
                 from [01m[Kgconf.h:5[m[K,
                 from [01m[Kgconf.c:2[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:32[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTimeVal[m[K' is deprecated: Use 'GDateTime' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |   [01;35m[KGTimeVal[m[K last_popdown;
      |   [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/galloca.h:34[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:32[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtypes.h:580:8:[m[K [01;36m[Knote: [m[Kdeclared here
  580 | struct [01;36m[K_GTimeVal[m[K
      |        [01;36m[K^~~~~~~~~[m[K
sed -i -e 's/\s\/\S\+/ /g' gconf.d
 CC     panel/gconf_panel.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o gconf_panel.o gconf_panel.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33[m[K,
                 from [01m[Kgconf.h:5[m[K,
                 from [01m[Kgconf_panel.c:2[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:32[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTimeVal[m[K' is deprecated: Use 'GDateTime' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |   [01;35m[KGTimeVal[m[K last_popdown;
      |   [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/galloca.h:34[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:32[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtypes.h:580:8:[m[K [01;36m[Knote: [m[Kdeclared here
  580 | struct [01;36m[K_GTimeVal[m[K
      |        [01;36m[K^~~~~~~~~[m[K
sed -i -e 's/\s\/\S\+/ /g' gconf_panel.d
 CC     panel/gconf_plugins.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o gconf_plugins.o gconf_plugins.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33[m[K,
                 from [01m[Kgconf.h:5[m[K,
                 from [01m[Kgconf_plugins.c:3[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:32[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTimeVal[m[K' is deprecated: Use 'GDateTime' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |   [01;35m[KGTimeVal[m[K last_popdown;
      |   [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/galloca.h:34[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:32[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtypes.h:580:8:[m[K [01;36m[Knote: [m[Kdeclared here
  580 | struct [01;36m[K_GTimeVal[m[K
      |        [01;36m[K^~~~~~~~~[m[K
sed -i -e 's/\s\/\S\+/ /g' gconf_plugins.d
 CC     panel/gtkbar.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o gtkbar.o gtkbar.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbox.h:35[m[K,
                 from [01m[Kgtkbar.h:32[m[K,
                 from [01m[Kgtkbar.c:27[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32[m[K,
                 from [01m[Kgtkbar.h:31[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
sed -i -e 's/\s\/\S\+/ /g' gtkbar.d
 CC     panel/gtkbgbox.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o gtkbgbox.o gtkbgbox.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35[m[K,
                 from [01m[Kgtkbgbox.h:32[m[K,
                 from [01m[Kgtkbgbox.c:28[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32[m[K,
                 from [01m[Kgtkbgbox.h:31[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126[m[K,
                 from [01m[Kbg.h:37[m[K,
                 from [01m[Kgtkbgbox.h:33[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTimeVal[m[K' is deprecated: Use 'GDateTime' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |   [01;35m[KGTimeVal[m[K last_popdown;
      |   [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/galloca.h:34[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:32[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtypes.h:580:8:[m[K [01;36m[Knote: [m[Kdeclared here
  580 | struct [01;36m[K_GTimeVal[m[K
      |        [01;36m[K^~~~~~~~~[m[K
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_class_init[m[K':
[01m[Kgtkbgbox.c:118:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_type_class_add_private[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  118 |     [01;35m[Kg_type_class_add_private[m[K (class, sizeof (GtkBgboxPrivate));
      |     [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:1497:10:[m[K [01;36m[Knote: [m[Kdeclared here
 1497 | void     [01;36m[Kg_type_class_add_private[m[K       (gpointer                    g_class,
      |          [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_init[m[K':
[01m[Kgtkbgbox.c:129:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  129 |     priv = G[01;35m[KTK_BGBOX_GET_PRIVATE (bgbox);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                                    
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_finalize[m[K':
[01m[Kgtkbgbox.c:148:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  148 |     priv = G[01;35m[KTK_BGBOX_GET_PRIVATE(GTK_WIDGET(object));[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                        
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_realize[m[K':
[01m[Kgtkbgbox.c:210:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  210 |     priv = G[01;35m[KTK_BGBOX_GET_PRIVATE (widget);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                                   
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_style_set[m[K':
[01m[Kgtkbgbox.c:235:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  235 |     priv = G[01;35m[KTK_BGBOX_GET_PRIVATE (widget);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                                   
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_size_allocate[m[K':
[01m[Kgtkbgbox.c:300:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  300 |         priv[01;35m[K = GTK_BGBOX_GET_PRIVATE (widget);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                               
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_bg_changed[m[K':
[01m[Kgtkbgbox.c:319:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  319 |     priv = G[01;35m[KTK_BGBOX_GET_PRIVATE (widget);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                                   
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_set_background[m[K':
[01m[Kgtkbgbox.c:335:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  335 |     priv = G[01;35m[KTK_BGBOX_GET_PRIVATE (widget);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                                   
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_set_bg_root[m[K':
[01m[Kgtkbgbox.c:376:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  376 |     priv = G[01;35m[KTK_BGBOX_GET_PRIVATE (widget);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                                   
[01m[Kgtkbgbox.c:[m[K In function '[01m[Kgtk_bgbox_set_bg_inherit[m[K':
[01m[Kgtkbgbox.c:399:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  399 |     priv = G[01;35m[KTK_BGBOX_GET_PRIVATE (widget);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                                   
sed -i -e 's/\s\/\S\+/ /g' gtkbgbox.d
 CC     panel/misc.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o misc.o misc.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33[m[K,
                 from [01m[Kmisc.c:6[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:32[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTimeVal[m[K' is deprecated: Use 'GDateTime' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |   [01;35m[KGTimeVal[m[K last_popdown;
      |   [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/galloca.h:34[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:32[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtypes.h:580:8:[m[K [01;36m[Knote: [m[Kdeclared here
  580 | struct [01;36m[K_GTimeVal[m[K
      |        [01;36m[K^~~~~~~~~[m[K
[01m[Kmisc.c:[m[K In function '[01m[Kget_utf8_property_list[m[K':
[01m[Kmisc.c:298:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "memmove"
  298 |             [01;35m[Kg_memmove(s - 1, s, result);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                               
sed -i -e 's/\s\/\S\+/ /g' misc.d
 CC     panel/panel.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o panel.o panel.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33[m[K,
                 from [01m[Kplugin.h:7[m[K,
                 from [01m[Kpanel.c:13[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:32[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTimeVal[m[K' is deprecated: Use 'GDateTime' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |   [01;35m[KGTimeVal[m[K last_popdown;
      |   [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/galloca.h:34[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:32[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gmodule.h:30[m[K,
                 from [01m[Kplugin.h:4[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtypes.h:580:8:[m[K [01;36m[Knote: [m[Kdeclared here
  580 | struct [01;36m[K_GTimeVal[m[K
      |        [01;36m[K^~~~~~~~~[m[K
[01m[Kplugin.h:29:31:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct _plugin_instance[m[K' declared inside parameter list will not be visible outside of this definition or declaration
   29 |     int (*constructor)(struct [01;35m[K_plugin_instance[m[K *this);
      |                               [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Kplugin.h:30:31:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct _plugin_instance[m[K' declared inside parameter list will not be visible outside of this definition or declaration
   30 |     void (*destructor)(struct [01;35m[K_plugin_instance[m[K *this);
      |                               [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Kplugin.h:31:32:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct _plugin_instance[m[K' declared inside parameter list will not be visible outside of this definition or declaration
   31 |     void (*save_config)(struct [01;35m[K_plugin_instance[m[K *this, FILE *fp);
      |                                [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Kplugin.h:32:38:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct _plugin_instance[m[K' declared inside parameter list will not be visible outside of this definition or declaration
   32 |     GtkWidget *(*edit_config)(struct [01;35m[K_plugin_instance[m[K *this);
      |                                      [01;35m[K^~~~~~~~~~~~~~~~[m[K
sed -i -e 's/\s\/\S\+/ /g' panel.d
 CC     panel/plugin.o
gcc -O2 -Wall -Werror -I.. -I../panel -I/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/j1gh40cfyrwhf36apyfab4iv3l1haibb-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev/include/cairo -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include -I/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev/include -I/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev/include/freetype2 -I/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev/include/pango-1.0 -I/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev/include/harfbuzz -pthread -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev/include -I/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include  -c -o plugin.o plugin.c -MMD 
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33[m[K,
                 from [01m[Kplugin.h:7[m[K,
                 from [01m[Kplugin.c:2[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1:[m[K [01;35m[Kwarning: [m[K'[01m[KGTypeDebugFlags[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 | [01;35m[Kvoid[m[K            gtk_type_init   (GTypeDebugFlags    debug_flags);
      | [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:32[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:725:1:[m[K [01;36m[Knote: [m[Kdeclared here
  725 | [01;36m[K{[m[K
      | [01;36m[K^[m[K
In file included from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30[m[K,
                 from [01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126[m[K:
[01m[K/nix/store/mgk8ipxsq47kq754lp0dnfhhxfq7gkpj-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTimeVal[m[K' is deprecated: Use 'GDateTime' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |   [01;35m[KGTimeVal[m[K last_popdown;
      |   [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/galloca.h:34[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:32[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gmodule.h:30[m[K,
                 from [01m[Kplugin.h:4[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtypes.h:580:8:[m[K [01;36m[Knote: [m[Kdeclared here
  580 | struct [01;36m[K_GTimeVal[m[K
      |        [01;36m[K^~~~~~~~~[m[K
[01m[Kplugin.h:29:31:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct _plugin_instance[m[K' declared inside parameter list will not be visible outside of this definition or declaration
   29 |     int (*constructor)(struct [01;35m[K_plugin_instance[m[K *this);
      |                               [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Kplugin.h:30:31:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct _plugin_instance[m[K' declared inside parameter list will not be visible outside of this definition or declaration
   30 |     void (*destructor)(struct [01;35m[K_plugin_instance[m[K *this);
      |                               [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Kplugin.h:31:32:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct _plugin_instance[m[K' declared inside parameter list will not be visible outside of this definition or declaration
   31 |     void (*save_config)(struct [01;35m[K_plugin_instance[m[K *this, FILE *fp);
      |                                [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Kplugin.h:32:38:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct _plugin_instance[m[K' declared inside parameter list will not be visible outside of this definition or declaration
   32 |     GtkWidget *(*edit_config)(struct [01;35m[K_plugin_instance[m[K *this);
      |                                      [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Kplugin.c:[m[K In function '[01m[Kplugin_start[m[K':
[01m[Kplugin.c:188:35:[m[K [01;31m[Kerror: [m[Kpassing argument 1 of '[01m[Kthis->class->constructor[m[K' from incompatible pointer type [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types]8;;[m[K]
  188 |     if (!this->class->constructor([01;31m[Kthis[m[K)) {
      |                                   [01;31m[K^~~~[m[K
      |                                   [01;31m[K|[m[K
      |                                   [01;31m[Kplugin_instance * {aka struct _plugin_instance *}[m[K
[01m[Kplugin.c:188:35:[m[K [01;36m[Knote: [m[Kexpected '[01m[Kstruct _plugin_instance *[m[K' but argument is of type '[01m[Kplugin_instance *[m[K' {aka '[01m[Kstruct _plugin_instance *[m[K'}
[01m[Kplugin.c:[m[K In function '[01m[Kplugin_stop[m[K':
[01m[Kplugin.c:202:29:[m[K [01;31m[Kerror: [m[Kpassing argument 1 of '[01m[Kthis->class->destructor[m[K' from incompatible pointer type [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types]8;;[m[K]
  202 |     this->class->destructor([01;31m[Kthis[m[K);
      |                             [01;31m[K^~~~[m[K
      |                             [01;31m[K|[m[K
      |                             [01;31m[Kplugin_instance * {aka struct _plugin_instance *}[m[K
[01m[Kplugin.c:202:29:[m[K [01;36m[Knote: [m[Kexpected '[01m[Kstruct _plugin_instance *[m[K' but argument is of type '[01m[Kplugin_instance *[m[K' {aka '[01m[Kstruct _plugin_instance *[m[K'}
make[1]: *** [../.config/rules.mk:276: plugin.o] Error 1
make[1]: Leaving directory '/build/source/panel'
make: *** [.config/rules.mk:46: panel] Error 2
```
