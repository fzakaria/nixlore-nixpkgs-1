From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: goocanvas3
Date: Fri, 17 Jan 2025 00:48:20 +0000
Message-ID: <374414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374414
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```
nix build nixpkgs#goocanvas3
```
### Can Hydra reproduce this build failure?

*N.A.*

### Link to Hydra build job

Hydra produced an HTTP 500 Internal Server Error: https://hydra.nixos.org/search?query=goocanvas3

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gxpmhb0p0fcdjkfx746139hxxk79nwsf-goocanvas-3.0.0.tar.xz
source root is goocanvas-3.0.0
setting SOURCE_DATE_EPOCH to timestamp 1610798841 of file goocanvas-3.0.0/docs/html/up.png
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/rvyrjhzjr2db95prnnxsz19zirajbvd1-goocanvas-3.0.0 --bindir=/nix/store/rvyrjhzjr2db95prnnxsz19zirajbvd1-goocanvas-3.0.0/bin --sbindir=/nix/store/rvyrjhzjr2db95prnnxsz19zirajbvd1-goocanvas-3.0.0/sbin --includedir=/nix/store/88v81zh76g7cx1jdq1rgyii9g7597xrf-goocanvas-3.0.0-dev/include --oldincludedir=/nix/store/88v81zh76g7cx1jdq1rgyii9g7597xrf-goocanvas-3.0.0-dev/include --mandir=/nix/store/rvyrjhzjr2db95prnnxsz19zirajbvd1-goocanvas-3.0.0/share/man --infodir=/nix/store/rvyrjhzjr2db95prnnxsz19zirajbvd1-goocanvas-3.0.0/share/info --docdir=/nix/store/rvyrjhzjr2db95prnnxsz19zirajbvd1-goocanvas-3.0.0/share/doc/goocanvas --libdir=/nix/store/rvyrjhzjr2db95prnnxsz19zirajbvd1-goocanvas-3.0.0/lib --libexecdir=/nix/store/rvyrjhzjr2db95prnnxsz19zirajbvd1-goocanvas-3.0.0/libexec --localedir=/nix/store/rvyrjhzjr2db95prnnxsz19zirajbvd1-goocanvas-3.0.0/share/locale
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking for library containing strerror... none required
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for grep that handles long lines and -e... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin/sed
checking for fgrep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/dd
checking how to truncate binary pipes... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether make supports nested variables... (cached) yes
checking pkg-config is at least version 0.9.0... yes
checking for PACKAGE... yes
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt
checking for gmsgfmt... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt
checking for xgettext... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/xgettext
checking for msgmerge... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge
checking for ld... ld -m elf_x86_64
checking if the linker (ld -m elf_x86_64) is GNU ld... yes
checking for shared library run path origin... done
checking 32-bit host C ABI... no
checking how to run the C preprocessor... gcc -E
checking for ELF binary format... yes
checking for the common suffixes of directories in the library search path... lib,lib,lib64
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyPreferredLanguages... no
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking for gobject-introspection... yes
checking for perl5... no
checking for perl... no
checking for some Win32 platform... no
checking for python... /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python
checking for python version... 3.1
checking for python platform... linux
checking for python script directory... ${prefix}/lib/python3.12/site-packages
checking for python extension module directory... ${exec_prefix}/lib/python3.12/site-packages
checking for gtk-doc... yes
checking for gtkdoc-check... gtkdoc-check.test
checking for gtkdoc-check... /nix/store/hscplbdfv8533mql5j13z4qvl8v2nf68-gtk-doc-1.34.0/bin/gtkdoc-check
checking for gtkdoc-rebase... /nix/store/hscplbdfv8533mql5j13z4qvl8v2nf68-gtk-doc-1.34.0/bin/gtkdoc-rebase
checking for gtkdoc-mkpdf... /nix/store/hscplbdfv8533mql5j13z4qvl8v2nf68-gtk-doc-1.34.0/bin/gtkdoc-mkpdf
checking whether to build gtk-doc documentation... no
checking for GTKDOC_DEPS... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating demo/Makefile
config.status: creating docs/Makefile
config.status: creating bindings/Makefile
config.status: creating bindings/python/Makefile
config.status: creating po/Makefile.in
config.status: creating goocanvas-3.0.pc
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing po-directories commands
config.status: creating po/POTFILES
config.status: creating po/Makefile
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/goocanvas-3.0.0'
Making all in src
make[2]: Entering directory '/build/goocanvas-3.0.0/src'
(cd . && /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/bin/glib-mkenums \
	--fhead "#ifndef __GOO_CANVAS_ENUM_TYPES_H__\n#define __GOO_CANVAS_ENUM_TYPES_H__\n\n#include <glib-object.h>\n\nG_BEGIN_DECLS\n" \
	--fprod "/* Enumerations from \"@filename@\" */\n" \
	--vhead "GType @enum_name@_get_type (void);\n#define GOO_TYPE_@ENUMSHORT@ (@enum_name@_get_type())\n\n\n" \
	--ftail "G_END_DECLS\n\n#endif /* __GOO_CANVAS_ENUM_TYPES_H__ */" \
	goocanvasellipse.h goocanvasgrid.h goocanvasgroup.h goocanvasimage.h goocanvasitem.h goocanvasitemmodel.h goocanvasitemsimple.h goocanvaspolyline.h goocanvaspath.h goocanvasrect.h goocanvasstyle.h goocanvastable.h goocanvastext.h goocanvasutils.h goocanvaswidget.h goocanvas.h) >> xgen-gtbh \
&& (cmp -s xgen-gtbh goocanvasenumtypes.h || cp xgen-gtbh goocanvasenumtypes.h ) \
&& rm -f xgen-gtbh \
&& echo timestamp > stamp-goocanvasenumtypes.h
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/bin/glib-genmarshal --prefix=goo_canvas_marshal ./goocanvasmarshal.list --header >> xgen-gmlh \
&& (cmp -s xgen-gmlh goocanvasmarshal.h || cp xgen-gmlh goocanvasmarshal.h) \
&& rm -f xgen-gmlh \
&& echo timestamp > stamp-goocanvasmarshal.h	
[1;32mINFO[0m: Reading ./goocanvasmarshal.list...
make  all-am
make[3]: Entering directory '/build/goocanvas-3.0.0/src'
  CC       goocanvasatk.lo
  CC       goocanvasellipse.lo
  CC       goocanvasenumtypes.lo
  CC       goocanvasgrid.lo
  CC       goocanvasgroup.lo
[01m[Kgoocanvasgroup.c:[m[K In function '[01m[Kgoo_canvas_group_class_init[m[K':
[01m[Kgoocanvasgroup.c:126:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_type_class_add_private[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  126 |   [01;35m[Kg_type_class_add_private[m[K (gobject_class, sizeof (GooCanvasGroupPrivate));
      |   [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:28[m[K,
                 from [01m[K/nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev/include/gtk-3.0/gdk/gdk.h:32[m[K,
                 from [01m[K/nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev/include/gtk-3.0/gtk/gtk.h:30[m[K,
                 from [01m[Kgoocanvasgroup.c:38[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:1497:10:[m[K [01;36m[Knote: [m[Kdeclared here
 1497 | void     [01;36m[Kg_type_class_add_private[m[K       (gpointer                    g_class,
      |          [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kgoocanvasgroup.c:[m[K In function '[01m[Kgoo_canvas_group_init[m[K':
[01m[Kgoocanvasgroup.c:148:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  148 |   GooCanvasG[01;35m[KroupPrivate* priv = GOO_CANVAS_GROUP_GET_PRIVATE (group);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K        
[01m[Kgoocanvasgroup.c:[m[K In function '[01m[Kgoo_canvas_group_get_private[m[K':
[01m[Kgoocanvasgroup.c:234:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  234 |     return G[01;35m[KOO_CANVAS_GROUP_MODEL_GET_PRIVATE (simple->model);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K               
[01m[Kgoocanvasgroup.c:236:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  236 |     return G[01;35m[KOO_CANVAS_GROUP_GET_PRIVATE (group);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                             
[01m[Kgoocanvasgroup.c:[m[K In function '[01m[Kgoo_canvas_group_model_class_init[m[K':
[01m[Kgoocanvasgroup.c:855:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_type_class_add_private[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  855 |   [01;35m[Kg_type_class_add_private[m[K (gobject_class, sizeof (GooCanvasGroupPrivate));
      |   [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:1497:10:[m[K [01;36m[Knote: [m[Kdeclared here
 1497 | void     [01;36m[Kg_type_class_add_private[m[K       (gpointer                    g_class,
      |          [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kgoocanvasgroup.c:[m[K In function '[01m[Kgoo_canvas_group_model_init[m[K':
[01m[Kgoocanvasgroup.c:869:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  869 |   GooCanvasG[01;35m[KroupPrivate *priv = GOO_CANVAS_GROUP_MODEL_GET_PRIVATE (gmodel);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K 
[01m[Kgoocanvasgroup.c:[m[K In function '[01m[Kgoo_canvas_group_model_get_property[m[K':
[01m[Kgoocanvasgroup.c:952:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  952 |   GooCanvasG[01;35m[KroupPrivate *priv = GOO_CANVAS_GROUP_MODEL_GET_PRIVATE (model);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K  
[01m[Kgoocanvasgroup.c:[m[K In function '[01m[Kgoo_canvas_group_model_set_property[m[K':
[01m[Kgoocanvasgroup.c:963:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  963 |   GooCanvasG[01;35m[KroupPrivate *priv = GOO_CANVAS_GROUP_MODEL_GET_PRIVATE (model);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K  
  CC       goocanvasimage.lo
[01m[Kgoocanvasimage.c:[m[K In function '[01m[Kgoo_canvas_image_get_private[m[K':
[01m[Kgoocanvasimage.c:160:20:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  160 |         return GOO_[01;35m[KCANVAS_IMAGE_MODEL_GET_PRIVATE (simple->model);[m[K
      |                    [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                  
[01m[Kgoocanvasimage.c:162:20:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  162 |         return GOO_[01;35m[KCANVAS_IMAGE_GET_PRIVATE (object);[m[K
      |                    [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                               
[01m[Kgoocanvasimage.c:166:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  166 |       return[01;35m[K GOO_CANVAS_IMAGE_MODEL_GET_PRIVATE (object);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K                    
[01m[Kgoocanvasimage.c:[m[K In function '[01m[Kgoo_canvas_image_init[m[K':
[01m[Kgoocanvasimage.c:174:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  174 |   GooCanvasI[01;35m[KmagePrivate *priv = GOO_CANVAS_IMAGE_GET_PRIVATE (image);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K        
[01m[Kgoocanvasimage.c:[m[K In function '[01m[Kgoo_canvas_image_class_init[m[K':
[01m[Kgoocanvasimage.c:589:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_type_class_add_private[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  589 |   [01;35m[Kg_type_class_add_private[m[K (gobject_class, sizeof (GooCanvasImagePrivate));
      |   [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:26[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28[m[K,
                 from [01m[K/nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:28[m[K,
                 from [01m[K/nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev/include/gtk-3.0/gdk/gdk.h:32[m[K,
                 from [01m[K/nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev/include/gtk-3.0/gtk/gtk.h:30[m[K,
                 from [01m[Kgoocanvasimage.c:34[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:1497:10:[m[K [01;36m[Knote: [m[Kdeclared here
 1497 | void     [01;36m[Kg_type_class_add_private[m[K       (gpointer                    g_class,
      |          [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kgoocanvasimage.c:[m[K In function '[01m[Kgoo_canvas_image_model_class_init[m[K':
[01m[Kgoocanvasimage.c:659:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_type_class_add_private[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  659 |   [01;35m[Kg_type_class_add_private[m[K (gobject_class, sizeof (GooCanvasImagePrivate));
      |   [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:1497:10:[m[K [01;36m[Knote: [m[Kdeclared here
 1497 | void     [01;36m[Kg_type_class_add_private[m[K       (gpointer                    g_class,
      |          [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kgoocanvasimage.c:[m[K In function '[01m[Kgoo_canvas_image_model_init[m[K':
[01m[Kgoocanvasimage.c:673:13:[m[K [01;35m[Kwarning: [m[KDeprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  673 |   GooCanvasI[01;35m[KmagePrivate *priv = GOO_CANVAS_IMAGE_MODEL_GET_PRIVATE (emodel);[m[K
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K 
  CC       goocanvasitem.lo
In file included from [01m[Kgoocanvasitem.c:19[m[K:
[01m[Kglib-2.82.1/include/glib-2.0/gobject/gobjectnotifyqueue.c:49:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTrashStack[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:94[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gi18n-lib.h:23[m[K,
                 from [01m[Kgoocanvasitem.c:18[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtrashstack.h:41:8:[m[K [01;36m[Knote: [m[Kdeclared here
   41 | struct [01;36m[K_GTrashStack[m[K
      |        [01;36m[K^~~~~~~~~~~~[m[K
  CC       goocanvasitemmodel.lo
In file included from [01m[Kgoocanvasitemmodel.c:24[m[K:
[01m[Kglib-2.82.1/include/glib-2.0/gobject/gobjectnotifyqueue.c:49:3:[m[K [01;35m[Kwarning: [m[K'[01m[KGTrashStack[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:94[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gi18n-lib.h:23[m[K,
                 from [01m[Kgoocanvasitemmodel.c:23[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gtrashstack.h:41:8:[m[K [01;36m[Knote: [m[Kdeclared here
   41 | struct [01;36m[K_GTrashStack[m[K
      |        [01;36m[K^~~~~~~~~~~~[m[K
  CC       goocanvasitemsimple.lo
[01m[Kgoocanvasitemsimple.c:[m[K In function '[01m[Kgoo_canvas_item_simple_set_model[m[K':
[01m[Kgoocanvasitemsimple.c:1539:15:[m[K [01;31m[Kerror: [m[Kassignment to '[01m[KGooCanvasItemModelSimple *[m[K' {aka '[01m[Kstruct _GooCanvasItemModelSimple *[m[K'} from incompatible pointer type '[01m[KGooCanvasItemModel *[m[K' {aka '[01m[Kstruct _GooCanvasItemModel *[m[K'} [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types]8;;[m[K]
 1539 |   item->model [01;31m[K=[m[K g_object_ref (model);
      |               [01;31m[K^[m[K
make[3]: *** [Makefile:627: goocanvasitemsimple.lo] Error 1
make[3]: Leaving directory '/build/goocanvas-3.0.0/src'
make[2]: *** [Makefile:504: all] Error 2
make[2]: Leaving directory '/build/goocanvas-3.0.0/src'
make[1]: *** [Makefile:511: all-recursive] Error 1
make[1]: Leaving directory '/build/goocanvas-3.0.0'
make: *** [Makefile:420: all] Error 2
```
### Additional context

I'm trying to do some maintenance on gpredict, but I can't upgrade goocanvas 2 to 3 because 3 is broken.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/v0g0bxsd5gw6k0jz2855f8h7l1218925-source`

### Notify maintainers

@bobby285271

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374414
