From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libadwaita
Date: Mon, 25 Mar 2024 09:53:56 +0000
Message-ID: <298884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298884
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *libadwaita*

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/gz0bvmjrv5a5j4r0zibnywcg7fqcm552-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/mwdlr8li29lxc7f18715lmi84bmgph0g-libadwaita-1.5.beta --libdir=/nix/store/mwdlr8li29lxc7f18715lmi84bmgph0g-libadwaita-1.5.beta/lib --libexecdir=/nix/store/mwdlr8li29lxc7f18715lmi84bmgph0g-libadwaita-1.5.beta/libexec --bindir=/nix/store/yvx8jm08sqxr242aw2744rplq5qfa4v7-libadwaita-1.5.beta-devdoc/bin --sbindir=/nix/store/yvx8jm08sqxr242aw2744rplq5qfa4v7-libadwaita-1.5.beta-devdoc/sbin --includedir=/nix/store/mq82pnrbdlb41ydvkp4pgmwnbaw4j7f5-libadwaita-1.5.beta-dev/include --mandir=/nix/store/yvx8jm08sqxr242aw2744rplq5qfa4v7-libadwaita-1.5.beta-devdoc/share/man --infodir=/nix/store/yvx8jm08sqxr242aw2744rplq5qfa4v7-libadwaita-1.5.beta-devdoc/share/info --localedir=/nix/store/mwdlr8li29lxc7f18715lmi84bmgph0g-libadwaita-1.5.beta/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dgtk_doc=true
[1mThe Meson build system[0m
Version: 1.3.2
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mlibadwaita[0m
Project version: [1m1.5.beta[0m
C compiler for the host machine: [1mgcc[0m (gcc 13.2.0 "gcc (GCC) 13.2.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.41
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Compiler for C supports arguments -Wcast-align: [1;32mYES[0m 
Compiler for C supports arguments -Wdate-time: [1;32mYES[0m 
Compiler for C supports arguments -Werror=format-security -Werror=format=2: [1;32mYES[0m 
Compiler for C supports arguments -Wendif-labels: [1;32mYES[0m 
Compiler for C supports arguments -Werror=incompatible-pointer-types: [1;32mYES[0m 
Compiler for C supports arguments -Werror=missing-declarations: [1;32mYES[0m 
Compiler for C supports arguments -Werror=overflow: [1;32mYES[0m 
Compiler for C supports arguments -Werror=return-type: [1;32mYES[0m 
Compiler for C supports arguments -Werror=shift-count-overflow: [1;32mYES[0m 
Compiler for C supports arguments -Werror=shift-overflow=2: [1;32mYES[0m 
Compiler for C supports arguments -Werror=implicit-fallthrough=3: [1;32mYES[0m 
Compiler for C supports arguments -Wformat-nonliteral: [1;32mYES[0m 
Compiler for C supports arguments -Wformat-security: [1;32mYES[0m 
Compiler for C supports arguments -Winit-self: [1;32mYES[0m 
Compiler for C supports arguments -Wmaybe-uninitialized: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-field-initializers: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-include-dirs: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-noreturn: [1;32mYES[0m 
Compiler for C supports arguments -Wnested-externs: [1;32mYES[0m 
Compiler for C supports arguments -Wno-missing-field-initializers: [1;32mYES[0m 
Compiler for C supports arguments -Wno-sign-compare: [1;32mYES[0m 
Compiler for C supports arguments -Wno-strict-aliasing: [1;32mYES[0m 
Compiler for C supports arguments -Wno-unused-parameter: [1;32mYES[0m 
Compiler for C supports arguments -Wold-style-definition: [1;32mYES[0m 
Compiler for C supports arguments -Wpointer-arith: [1;32mYES[0m 
Compiler for C supports arguments -Wredundant-decls: [1;32mYES[0m 
Compiler for C supports arguments -Wshadow: [1;32mYES[0m 
Compiler for C supports arguments -Wstrict-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Wswitch-default: [1;32mYES[0m 
Compiler for C supports arguments -Wswitch-enum: [1;32mYES[0m 
Compiler for C supports arguments -Wtype-limits: [1;32mYES[0m 
Compiler for C supports arguments -Wundef: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-function: [1;32mYES[0m 
Compiler for C supports arguments -Wfloat-equal: [1;32mYES[0m 
Program [1msassc[0m found: [1;32mYES[0m (/nix/store/43m1j3lkxy5znimzqj66b5q49bads8la-sassc-3.6.2/bin/sassc)
Found pkg-config: [1;32mYES[0m [1m(/nix/store/zwkj99kd2dzccjvnclys91cvs5cg9cib-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Build-time dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources)
Dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources)
Configuring [1madw-version.h[0m using configuration
Build-time dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-mkenums[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-mkenums)
Dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-mkenums[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-mkenums)
Dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-mkenums[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-mkenums)
Dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-mkenums[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-mkenums)
Dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-genmarshal[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-genmarshal)
Program [1mgen-public-types.py[0m found: [1;32mYES[0m (/nix/store/7wz6hm9i8wljz0hgwz1wqmn2zlbgavrq-python3-3.11.8/bin/python3.11 /build/source/src/gen-public-types.py)
Dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Run-time dependency [1mgtk4[0m found: [1;32mYES[0m [36m4.12.5[0m
Run-time dependency [1mappstream[0m found: [1;32mYES[0m [36m1.0.2[0m
Dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Run-time dependency [1mfribidi[0m found: [1;32mYES[0m [36m1.0.13[0m
Library [1mm[0m found: [1;32mYES[0m
Configuring [1mconfig.h[0m using configuration
Checking if "[1mld_supports_version_script[0m" : links: [1;32mYES[0m 
Run-time dependency [1mgobject-introspection-1.0[0m found: [1;32mYES[0m [36m1.78.1[0m
Dependency [1mgobject-introspection-1.0[0m found: [1;32mYES[0m [36m1.78.1[0m [1;34m(cached)[0m
Program [1m/nix/store/6wvlbs0p3fjiv2mp5nk78vll3nrbplws-gobject-introspection-1.78.1-dev/bin/g-ir-scanner[0m found: [1;32mYES[0m (/nix/store/6wvlbs0p3fjiv2mp5nk78vll3nrbplws-gobject-introspection-1.78.1-dev/bin/g-ir-scanner)
Dependency [1mgobject-introspection-1.0[0m found: [1;32mYES[0m [36m1.78.1[0m [1;34m(cached)[0m
Program [1m/nix/store/6wvlbs0p3fjiv2mp5nk78vll3nrbplws-gobject-introspection-1.78.1-dev/bin/g-ir-compiler[0m found: [1;32mYES[0m (/nix/store/6wvlbs0p3fjiv2mp5nk78vll3nrbplws-gobject-introspection-1.78.1-dev/bin/g-ir-compiler)
Program [1mvapigen[0m found: [1;32mYES[0m (/nix/store/sk9bmr4r45452by5gq0bk0klw09hizi6-vala-0.56.14/bin/vapigen)
Program [1mmsgfmt[0m found: [1;32mYES[0m (/nix/store/vpnjryq35yw1mm7p3885nzkzbk6hzgf8-gettext-0.21.1/bin/msgfmt)
Program [1mmsginit[0m found: [1;32mYES[0m (/nix/store/vpnjryq35yw1mm7p3885nzkzbk6hzgf8-gettext-0.21.1/bin/msginit)
Program [1mmsgmerge[0m found: [1;32mYES[0m (/nix/store/vpnjryq35yw1mm7p3885nzkzbk6hzgf8-gettext-0.21.1/bin/msgmerge)
Program [1mxgettext[0m found: [1;32mYES[0m (/nix/store/vpnjryq35yw1mm7p3885nzkzbk6hzgf8-gettext-0.21.1/bin/xgettext)
Program [1mdesktop-file-validate[0m found: [1;31mNO[0m
Program [1mdate[0m found: [1;32mYES[0m (/nix/store/43dnc4h7x0p8ybaq38aaxkhy722kzrx2-coreutils-9.4/bin/date)
Program [1msh[0m found: [1;32mYES[0m (/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh)
Configuring [1morg.gnome.Adwaita1.Demo.metainfo.xml.in[0m using configuration
Program [1mappstreamcli[0m found: [1;32mYES[0m (/nix/store/j0zwf8r96j07zgck73xxgcxy9dw95wx9-appstream-1.0.2/bin/appstreamcli)
Configuring [1mconfig.h.in[0m using configuration
Dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources)
Dependency [1mgtk4[0m found: [1;32mYES[0m [36m4.12.5[0m [1;34m(cached)[0m
Dependency [1mlibadwaita-1[0m found: [1;32mYES[0m [36m1.5.beta[0m [1;34m(overridden)[0m
Dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources)
Dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.78.4[0m [1;34m(cached)[0m
Program [1m/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources[0m found: [1;32mYES[0m (/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/bin/glib-compile-resources)
Configuring [1mlibadwaita.toml[0m using configuration
Build-time dependency [1mgi-docgen[0m found: [1;32mYES[0m [36m2023.3[0m
Program [1mgi-docgen[0m found: [1;32mYES[0m (/nix/store/5ypag4d8q648nhvc80qamj275xrhhigs-gi-docgen-2023.3/bin/gi-docgen)
Configuring [1mrun[0m using configuration
Build targets in project: [1m141[0m

libadwaita [36m1.5.beta[0m

  [1mOptions[0m
    Tests        : true
    Examples     : true
    Documentation: true
    Introspection: true
    Vapi         : true

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/yvx8jm08sqxr242aw2744rplq5qfa4v7-libadwaita-1.5.beta-devdoc/bin
    buildtype    : plain
    includedir   : /nix/store/mq82pnrbdlb41ydvkp4pgmwnbaw4j7f5-libadwaita-1.5.beta-dev/include
    infodir      : /nix/store/yvx8jm08sqxr242aw2744rplq5qfa4v7-libadwaita-1.5.beta-devdoc/share/info
    libdir       : /nix/store/mwdlr8li29lxc7f18715lmi84bmgph0g-libadwaita-1.5.beta/lib
    libexecdir   : /nix/store/mwdlr8li29lxc7f18715lmi84bmgph0g-libadwaita-1.5.beta/libexec
    localedir    : /nix/store/mwdlr8li29lxc7f18715lmi84bmgph0g-libadwaita-1.5.beta/share/locale
    mandir       : /nix/store/yvx8jm08sqxr242aw2744rplq5qfa4v7-libadwaita-1.5.beta-devdoc/share/man
    prefix       : /nix/store/mwdlr8li29lxc7f18715lmi84bmgph0g-libadwaita-1.5.beta
    sbindir      : /nix/store/yvx8jm08sqxr242aw2744rplq5qfa4v7-libadwaita-1.5.beta-devdoc/sbin
    wrap_mode    : nodownload
    gtk_doc      : true

Found ninja-1.11.1 at /nix/store/sxkp17y5ilj8j2kabc6lh74d6v0mhpgq-ninja-1.11.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j12
[1/380] Generating src/stylesheet/defaults-dark.scss with a custom command
[2/380] Generating src/stylesheet/defaults-light.scss with a custom command
[3/380] Building translation po/ab/LC_MESSAGES/libadwaita-ab.mo
[4/380] Generating src/adw-resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[5/380] Building translation po/be/LC_MESSAGES/libadwaita-be.mo
[6/380] Building translation po/bg/LC_MESSAGES/libadwaita-bg.mo
[7/380] Building translation po/cs/LC_MESSAGES/libadwaita-cs.mo
[8/380] Building translation po/ca/LC_MESSAGES/libadwaita-ca.mo
[9/380] Building translation po/da/LC_MESSAGES/libadwaita-da.mo
[10/380] Building translation po/de/LC_MESSAGES/libadwaita-de.mo
[11/380] Building translation po/el/LC_MESSAGES/libadwaita-el.mo
[12/380] Building translation po/es/LC_MESSAGES/libadwaita-es.mo
[13/380] Generating src/adw-resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[14/380] Building translation po/en_GB/LC_MESSAGES/libadwaita-en_GB.mo
[15/380] Building translation po/eo/LC_MESSAGES/libadwaita-eo.mo
[16/380] Building translation po/eu/LC_MESSAGES/libadwaita-eu.mo
[17/380] Building translation po/fa/LC_MESSAGES/libadwaita-fa.mo
[18/380] Building translation po/fur/LC_MESSAGES/libadwaita-fur.mo
[19/380] Building translation po/fi/LC_MESSAGES/libadwaita-fi.mo
[20/380] Building translation po/fr/LC_MESSAGES/libadwaita-fr.mo
[21/380] Building translation po/he/LC_MESSAGES/libadwaita-he.mo
[22/380] Generating glib marshaller header src/adw-marshalers_h
INFO: Reading ../src/adw-marshalers.list...
[23/380] Building translation po/gl/LC_MESSAGES/libadwaita-gl.mo
[24/380] Building translation po/hi/LC_MESSAGES/libadwaita-hi.mo
[25/380] Building translation po/hu/LC_MESSAGES/libadwaita-hu.mo
[26/380] Building translation po/hr/LC_MESSAGES/libadwaita-hr.mo
[27/380] Building translation po/id/LC_MESSAGES/libadwaita-id.mo
[28/380] Building translation po/it/LC_MESSAGES/libadwaita-it.mo
[29/380] Building translation po/ja/LC_MESSAGES/libadwaita-ja.mo
[30/380] Building translation po/kk/LC_MESSAGES/libadwaita-kk.mo
[31/380] Building translation po/ka/LC_MESSAGES/libadwaita-ka.mo
[32/380] Building translation po/ko/LC_MESSAGES/libadwaita-ko.mo
[33/380] Building translation po/lt/LC_MESSAGES/libadwaita-lt.mo
[34/380] Building translation po/nb/LC_MESSAGES/libadwaita-nb.mo
[35/380] Building translation po/ne/LC_MESSAGES/libadwaita-ne.mo
[36/380] Building translation po/nl/LC_MESSAGES/libadwaita-nl.mo
[37/380] Building translation po/oc/LC_MESSAGES/libadwaita-oc.mo
[38/380] Building translation po/pl/LC_MESSAGES/libadwaita-pl.mo
[39/380] Building translation po/pt/LC_MESSAGES/libadwaita-pt.mo
[40/380] Building translation po/pt_BR/LC_MESSAGES/libadwaita-pt_BR.mo
[41/380] Building translation po/ru/LC_MESSAGES/libadwaita-ru.mo
[42/380] Building translation po/ro/LC_MESSAGES/libadwaita-ro.mo
[43/380] Building translation po/sl/LC_MESSAGES/libadwaita-sl.mo
[44/380] Building translation po/tr/LC_MESSAGES/libadwaita-tr.mo
[45/380] Building translation po/sk/LC_MESSAGES/libadwaita-sk.mo
[46/380] Building translation po/sr/LC_MESSAGES/libadwaita-sr.mo
[47/380] Building translation po/uk/LC_MESSAGES/libadwaita-uk.mo
[48/380] Building translation po/sv/LC_MESSAGES/libadwaita-sv.mo
[49/380] Building translation po/vi/LC_MESSAGES/libadwaita-vi.mo
[50/380] Building translation po/zh_CN/LC_MESSAGES/libadwaita-zh_CN.mo
[51/380] Building translation po/zh_TW/LC_MESSAGES/libadwaita-zh_TW.mo
[52/380] Generating glib marshaller source src/adw-marshalers_c
INFO: Reading ../src/adw-marshalers.list...
[53/380] Generating tests/adwaita-test-resources_c with a custom command
[54/380] Generating tests/adwaita-test-resources_h with a custom command
[55/380] Generating doc/tools/screenshot-resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[56/380] Generating doc/tools/screenshot-resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[57/380] Generating GObject enum file src/adw-enums-private.c (wrapped by meson because command contains newlines, to capture output)
[58/380] Generating GObject enum file src/adw-enums-private.h (wrapped by meson because command contains newlines, to capture output)
[59/380] Generating GObject enum file src/adw-enums.c (wrapped by meson because command contains newlines, to capture output)
[60/380] Generating GObject enum file src/adw-enums.h (wrapped by meson because command contains newlines, to capture output)
[61/380] Generating demo/config.h with a custom command
[62/380] Merging translations for demo/data/org.gnome.Adwaita1.Demo.desktop
[63/380] Merging translations for demo/data/org.gnome.Adwaita1.Demo.metainfo.xml
[64/380] Generating src/adw-public-types.c with a custom command (wrapped by meson to capture output)
[65/380] Generating demo/adwaita-demo-resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[66/380] Generating src/stylesheet/base.scss with a custom command
[67/380] Generating src/stylesheet/base-hc.scss with a custom command
[68/380] Generating demo/adwaita-demo-resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[69/380] Generating src/stylesheet/adwaita-stylesheet-resources_h with a custom command
[70/380] Generating src/stylesheet/adwaita-stylesheet-resources_c with a custom command
[71/380] Compiling C object src/libadwaita-1.so.0.p/meson-generated_.._adw-enums-private.c.o
[72/380] Compiling C object tests/manual/test-avatar-colors.p/test-avatar-colors.c.o
[73/380] Compiling C object tests/manual/test-alert-dialogs.p/test-alert-dialogs.c.o
[74/380] Compiling C object examples/hello-world/hello.p/hello.c.o
[75/380] Compiling C object src/libadwaita-1.so.0.p/meson-generated_.._adw-marshalers.c.o
[76/380] Compiling C object tests/manual/test-button-states.p/test-button-states.c.o
[77/380] Compiling C object tests/manual/test-toolbars.p/test-toolbars.c.o
[78/380] Compiling C object tests/manual/test-split-views.p/test-split-views.c.o
[79/380] Compiling C object tests/manual/test-navigation.p/test-navigation.c.o
[80/380] Compiling C object tests/manual/test-breakpoints.p/test-breakpoints.c.o
[81/380] Compiling C object src/libadwaita-1.so.0.p/meson-generated_.._adw-enums.c.o
[82/380] Compiling C object demo/adwaita-1-demo.p/pages_animations_adw-demo-page-animations.c.o
[83/380] Compiling C object src/libadwaita-1.so.0.p/meson-generated_.._adw-resources.c.o
[84/380] Compiling C object demo/adwaita-1-demo.p/pages_about_adw-demo-page-about.c.o
[85/380] Compiling C object src/libadwaita-1.so.0.p/meson-generated_.._stylesheet_adwaita-stylesheet-resources.c.o
[86/380] Compiling C object src/libadwaita-1.so.0.p/meson-generated_.._adw-public-types.c.o
[87/380] Compiling C object src/libadwaita-1.so.0.p/adw-animation-util.c.o
[88/380] Compiling C object src/libadwaita-1.so.0.p/adw-animation.c.o
[89/380] Compiling C object src/libadwaita-1.so.0.p/adw-avatar.c.o
[90/380] Compiling C object src/libadwaita-1.so.0.p/adw-animation-target.c.o
[91/380] Compiling C object src/libadwaita-1.so.0.p/adw-action-row.c.o
[92/380] Compiling C object src/libadwaita-1.so.0.p/adw-application.c.o
[93/380] Compiling C object src/libadwaita-1.so.0.p/adw-alert-dialog.c.o
[94/380] Compiling C object src/libadwaita-1.so.0.p/adw-application-window.c.o
[95/380] Compiling C object src/libadwaita-1.so.0.p/adw-bin.c.o
[96/380] Compiling C object src/libadwaita-1.so.0.p/adw-about-dialog.c.o
[97/380] Compiling C object src/libadwaita-1.so.0.p/adw-banner.c.o
[98/380] Compiling C object src/libadwaita-1.so.0.p/adw-breakpoint-bin.c.o
[99/380] Compiling C object src/libadwaita-1.so.0.p/adw-button-content.c.o
[100/380] Compiling C object src/libadwaita-1.so.0.p/adw-about-window.c.o
[101/380] Compiling C object src/libadwaita-1.so.0.p/adw-carousel-indicator-lines.c.o
[102/380] Compiling C object src/libadwaita-1.so.0.p/adw-easing.c.o
[103/380] Compiling C object src/libadwaita-1.so.0.p/adw-carousel-indicator-dots.c.o
[104/380] Compiling C object src/libadwaita-1.so.0.p/adw-breakpoint.c.o
[105/380] Compiling C object src/libadwaita-1.so.0.p/adw-clamp.c.o
[106/380] Compiling C object src/libadwaita-1.so.0.p/adw-fold-threshold-policy.c.o
[107/380] Compiling C object src/libadwaita-1.so.0.p/adw-clamp-scrollable.c.o
[108/380] Compiling C object src/libadwaita-1.so.0.p/adw-clamp-layout.c.o
[109/380] Compiling C object src/libadwaita-1.so.0.p/adw-carousel.c.o
[110/380] Compiling C object src/libadwaita-1.so.0.p/adw-combo-row.c.o
[111/380] Compiling C object src/libadwaita-1.so.0.p/adw-navigation-direction.c.o
[112/380] Compiling C object src/libadwaita-1.so.0.p/adw-enum-list-model.c.o
[113/380] Compiling C object src/libadwaita-1.so.0.p/adw-length-unit.c.o
[114/380] Compiling C object src/libadwaita-1.so.0.p/adw-dialog.c.o
[115/380] Compiling C object src/libadwaita-1.so.0.p/adw-entry-row.c.o
[116/380] Compiling C object src/libadwaita-1.so.0.p/adw-expander-row.c.o
[117/380] Compiling C object src/libadwaita-1.so.0.p/adw-main.c.o
[118/380] Compiling C object src/libadwaita-1.so.0.p/adw-header-bar.c.o
[119/380] Compiling C object src/libadwaita-1.so.0.p/adw-message-dialog.c.o
[120/380] Compiling C object src/libadwaita-1.so.0.p/adw-password-entry-row.c.o
[121/380] Compiling C object src/libadwaita-1.so.0.p/adw-flap.c.o
[122/380] Compiling C object src/libadwaita-1.so.0.p/adw-overlay-split-view.c.o
[123/380] Compiling C object src/libadwaita-1.so.0.p/adw-spring-params.c.o
[124/380] Compiling C object src/libadwaita-1.so.0.p/adw-preferences-group.c.o
[125/380] Compiling C object src/libadwaita-1.so.0.p/adw-navigation-split-view.c.o
[126/380] Compiling C object src/libadwaita-1.so.0.p/adw-leaflet.c.o
[127/380] Compiling C object src/libadwaita-1.so.0.p/adw-preferences-dialog.c.o
[128/380] Compiling C object src/libadwaita-1.so.0.p/adw-preferences-page.c.o
[129/380] Compiling C object src/libadwaita-1.so.0.p/adw-spring-animation.c.o
[130/380] Compiling C object src/libadwaita-1.so.0.p/adw-preferences-row.c.o
[131/380] Compiling C object src/libadwaita-1.so.0.p/adw-split-button.c.o
[132/380] Compiling C object src/libadwaita-1.so.0.p/adw-status-page.c.o
[133/380] Compiling C object src/libadwaita-1.so.0.p/adw-preferences-window.c.o
[134/380] Compiling C object src/libadwaita-1.so.0.p/adw-navigation-view.c.o
[135/380] Compiling C object src/libadwaita-1.so.0.p/adw-spin-row.c.o
[136/380] Compiling C object src/libadwaita-1.so.0.p/adw-style-manager.c.o
[137/380] Compiling C object src/libadwaita-1.so.0.p/adw-swipeable.c.o
[138/380] Compiling C object src/libadwaita-1.so.0.p/adw-swipe-tracker.c.o
[139/380] Compiling C object src/libadwaita-1.so.0.p/adw-switch-row.c.o
[140/380] Compiling C object src/libadwaita-1.so.0.p/adw-version.c.o
[141/380] Compiling C object src/libadwaita-1.so.0.p/adw-tab-button.c.o
[142/380] Compiling C object src/libadwaita-1.so.0.p/adw-squeezer.c.o
[143/380] Compiling C object src/libadwaita-1.so.0.p/adw-tab-bar.c.o
[144/380] Compiling C object src/libadwaita-1.so.0.p/adw-tab-overview.c.o
[145/380] Compiling C object src/libadwaita-1.so.0.p/adw-toolbar-view.c.o
[146/380] Compiling C object src/libadwaita-1.so.0.p/adw-timed-animation.c.o
[147/380] Compiling C object src/libadwaita-1.so.0.p/adw-bidi.c.o
[148/380] Compiling C object src/libadwaita-1.so.0.p/adw-toast.c.o
[149/380] Compiling C object src/libadwaita-1.so.0.p/adw-view-switcher.c.o
[150/380] Compiling C object src/libadwaita-1.so.0.p/adw-view-switcher-title.c.o
[151/380] Compiling C object src/libadwaita-1.so.0.p/adw-toast-overlay.c.o
[152/380] Compiling C object src/libadwaita-1.so.0.p/adw-window-title.c.o
[153/380] Compiling C object src/libadwaita-1.so.0.p/adw-window.c.o
[154/380] Compiling C object src/libadwaita-1.so.0.p/adw-view-switcher-bar.c.o
[155/380] Compiling C object src/libadwaita-1.so.0.p/adw-dialog-host.c.o
[156/380] Compiling C object src/libadwaita-1.so.0.p/adw-view-stack.c.o
[157/380] Compiling C object src/libadwaita-1.so.0.p/adw-back-button.c.o
[158/380] Compiling C object src/libadwaita-1.so.0.p/adw-gtkbuilder-utils.c.o
[159/380] Compiling C object src/libadwaita-1.so.0.p/adw-settings-impl.c.o
[160/380] Compiling C object src/libadwaita-1.so.0.p/adw-fading-label.c.o
[161/380] Compiling C object src/libadwaita-1.so.0.p/adw-indicator-bin.c.o
[162/380] Compiling C object src/libadwaita-1.so.0.p/adw-gizmo.c.o
[163/380] Compiling C object src/libadwaita-1.so.0.p/adw-settings-impl-gsettings.c.o
[164/380] Compiling C object src/libadwaita-1.so.0.p/adw-floating-sheet.c.o
[165/380] Compiling C object src/libadwaita-1.so.0.p/adw-tab-view.c.o
[166/380] Compiling C object src/libadwaita-1.so.0.p/adw-inspector-page.c.o
[167/380] Compiling C object src/libadwaita-1.so.0.p/adw-bottom-sheet.c.o
[168/380] Compiling C object src/libadwaita-1.so.0.p/adw-settings.c.o
[169/380] Compiling C object src/libadwaita-1.so.0.p/adw-shadow-helper.c.o
[170/380] Compiling C object src/libadwaita-1.so.0.p/adw-settings-impl-legacy.c.o
[171/380] Compiling C object src/libadwaita-1.so.0.p/adw-settings-impl-portal.c.o
[172/380] Compiling C object src/libadwaita-1.so.0.p/adw-toast-widget.c.o
[173/380] Compiling C object demo/adwaita-1-demo.p/meson-generated_.._adwaita-demo-resources.c.o
[174/380] Compiling C object src/libadwaita-1.so.0.p/adw-view-switcher-button.c.o
[175/380] Compiling C object src/libadwaita-1.so.0.p/adw-tab.c.o
[176/380] Compiling C object src/libadwaita-1.so.0.p/adw-tab-thumbnail.c.o
[177/380] Compiling C object demo/adwaita-1-demo.p/pages_buttons_adw-demo-page-buttons.c.o
[178/380] Compiling C object demo/adwaita-1-demo.p/pages_banners_adw-demo-page-banners.c.o
[179/380] Compiling C object demo/adwaita-1-demo.p/pages_avatar_adw-demo-page-avatar.c.o
[180/380] Compiling C object src/libadwaita-1.so.0.p/adw-widget-utils.c.o
[181/380] Compiling C object demo/adwaita-1-demo.p/pages_carousel_adw-demo-page-carousel.c.o
[182/380] Compiling C object demo/adwaita-1-demo.p/pages_dialogs_adw-demo-page-dialogs.c.o
[183/380] Compiling C object demo/adwaita-1-demo.p/pages_clamp_adw-demo-page-clamp.c.o
[184/380] Compiling C object demo/adwaita-1-demo.p/pages_lists_adw-demo-page-lists.c.o
[185/380] Compiling C object demo/adwaita-1-demo.p/pages_navigation-view_adw-navigation-view-demo-window.c.o
[186/380] Compiling C object demo/adwaita-1-demo.p/pages_navigation-view_adw-demo-page-navigation-view.c.o
[187/380] Compiling C object demo/adwaita-1-demo.p/pages_split-views_adw-demo-page-split-views.c.o
[188/380] Compiling C object demo/adwaita-1-demo.p/pages_split-views_adw-overlay-split-view-demo-window.c.o
[189/380] Compiling C object demo/adwaita-1-demo.p/pages_split-views_adw-navigation-split-view-demo-window.c.o
[190/380] Compiling C object demo/adwaita-1-demo.p/pages_tab-view_adw-tab-view-demo-page.c.o
[191/380] Compiling C object demo/adwaita-1-demo.p/pages_styles_adw-demo-page-styles.c.o
[192/380] Compiling C object demo/adwaita-1-demo.p/pages_tab-view_adw-tab-view-demo-window.c.o
[193/380] Compiling C object src/libadwaita-1.so.0.p/adw-tab-grid.c.o
[194/380] Compiling C object demo/adwaita-1-demo.p/pages_view-switcher_adw-view-switcher-demo-window.c.o
[195/380] Compiling C object demo/adwaita-1-demo.p/pages_styles_adw-style-demo-window.c.o
[196/380] Compiling C object src/libadwaita-1.so.0.p/adw-tab-box.c.o
[197/380] Compiling C object tests/test-about-dialog.p/meson-generated_.._adwaita-test-resources.c.o
[198/380] Compiling C object demo/adwaita-1-demo.p/pages_toasts_adw-demo-page-toasts.c.o
[199/380] Compiling C object demo/adwaita-1-demo.p/pages_tab-view_adw-demo-page-tab-view.c.o
[200/380] Compiling C object demo/adwaita-1-demo.p/pages_view-switcher_adw-demo-page-view-switcher.c.o
[201/380] Compiling C object demo/adwaita-1-demo.p/adwaita-demo.c.o
[202/380] Compiling C object tests/test-about-window.p/meson-generated_.._adwaita-test-resources.c.o
[203/380] Linking target src/libadwaita-1.so.0
[204/380] Compiling C object demo/adwaita-1-demo.p/adw-demo-window.c.o
[205/380] Compiling C object tests/test-action-row.p/meson-generated_.._adwaita-test-resources.c.o
[206/380] Compiling C object demo/adwaita-1-demo.p/pages_welcome_adw-demo-page-welcome.c.o
[207/380] Compiling C object tests/manual/test-view-switcher-bars.p/test-view-switcher-bars.c.o
[208/380] Generating symbol file src/libadwaita-1.so.0.p/libadwaita-1.so.0.symbols
[209/380] Compiling C object demo/adwaita-1-demo.p/adw-demo-preferences-window.c.o
[210/380] Compiling C object tests/test-alert-dialog.p/meson-generated_.._adwaita-test-resources.c.o
[211/380] Compiling C object tests/test-animation.p/meson-generated_.._adwaita-test-resources.c.o
[212/380] Compiling C object demo/adwaita-1-demo.p/adw-demo-debug-info.c.o
[213/380] Compiling C object tests/test-about-dialog.p/test-about-dialog.c.o
[214/380] Linking target tests/manual/test-avatar-colors
[215/380] Compiling C object tests/test-about-window.p/test-about-window.c.o
[216/380] Compiling C object tests/test-animation-target.p/meson-generated_.._adwaita-test-resources.c.o
[217/380] Linking target tests/manual/test-alert-dialogs
[218/380] Linking target examples/hello-world/hello
[219/380] Compiling C object tests/test-animation.p/test-animation.c.o
[220/380] Compiling C object tests/test-action-row.p/test-action-row.c.o
[221/380] Linking target tests/manual/test-breakpoints
[222/380] Linking target tests/manual/test-button-states
[223/380] Linking target demo/adwaita-1-demo
[224/380] Linking target tests/manual/test-split-views
[225/380] Linking target tests/test-about-window
[226/380] Linking target tests/manual/test-toolbars
[227/380] Linking target tests/manual/test-navigation
[228/380] Linking target tests/manual/test-view-switcher-bars
[229/380] Linking target tests/test-action-row
[230/380] Linking target tests/test-about-dialog
[231/380] Compiling C object tests/test-alert-dialog.p/test-alert-dialog.c.o
[232/380] Compiling C object tests/test-application-window.p/meson-generated_.._adwaita-test-resources.c.o
[233/380] Linking target tests/test-animation
[234/380] Compiling C object tests/test-banner.p/meson-generated_.._adwaita-test-resources.c.o
[235/380] Compiling C object tests/test-avatar.p/meson-generated_.._adwaita-test-resources.c.o
[236/380] Compiling C object tests/test-bin.p/meson-generated_.._adwaita-test-resources.c.o
[237/380] Compiling C object tests/test-application-window.p/test-application-window.c.o
[238/380] Compiling C object tests/test-breakpoint.p/meson-generated_.._adwaita-test-resources.c.o
[239/380] Compiling C object tests/test-breakpoint-bin.p/meson-generated_.._adwaita-test-resources.c.o
[240/380] Compiling C object tests/test-animation-target.p/test-animation-target.c.o
[241/380] Linking target tests/test-alert-dialog
[242/380] Compiling C object tests/test-button-content.p/meson-generated_.._adwaita-test-resources.c.o
[243/380] Compiling C object tests/test-bin.p/test-bin.c.o
[244/380] Linking target tests/test-application-window
[245/380] Compiling C object tests/test-breakpoint.p/test-breakpoint.c.o
[246/380] Compiling C object tests/test-breakpoint-bin.p/test-breakpoint-bin.c.o
[247/380] Compiling C object tests/test-carousel.p/meson-generated_.._adwaita-test-resources.c.o
[248/380] Compiling C object tests/test-avatar.p/test-avatar.c.o
[249/380] Compiling C object tests/test-banner.p/test-banner.c.o
[250/380] Compiling C object tests/test-carousel-indicator-dots.p/meson-generated_.._adwaita-test-resources.c.o
[251/380] Linking target tests/test-animation-target
[252/380] Linking target tests/test-bin
[253/380] Compiling C object tests/test-carousel-indicator-lines.p/meson-generated_.._adwaita-test-resources.c.o
[254/380] Linking target tests/test-breakpoint
[255/380] Linking target tests/test-breakpoint-bin
[256/380] Linking target tests/test-avatar
[257/380] Linking target tests/test-banner
[258/380] Compiling C object tests/test-combo-row.p/meson-generated_.._adwaita-test-resources.c.o
[259/380] Compiling C object tests/test-button-content.p/test-button-content.c.o
[260/380] Compiling C object tests/test-dialog.p/meson-generated_.._adwaita-test-resources.c.o
[261/380] Compiling C object tests/test-easing.p/meson-generated_.._adwaita-test-resources.c.o
[262/380] Compiling C object tests/test-carousel-indicator-lines.p/test-carousel-indicator-lines.c.o
[263/380] Compiling C object tests/test-carousel.p/test-carousel.c.o
[264/380] Compiling C object tests/test-expander-row.p/meson-generated_.._adwaita-test-resources.c.o
[265/380] Compiling C object tests/test-entry-row.p/meson-generated_.._adwaita-test-resources.c.o
[266/380] Linking target tests/test-button-content
[267/380] Compiling C object tests/test-carousel-indicator-dots.p/test-carousel-indicator-dots.c.o
[268/380] Compiling C object tests/test-easing.p/test-easing.c.o
[269/380] Linking target tests/test-carousel-indicator-lines
[270/380] Linking target tests/test-carousel
[271/380] Compiling C object tests/test-flap.p/meson-generated_.._adwaita-test-resources.c.o
[272/380] Compiling C object tests/test-header-bar.p/meson-generated_.._adwaita-test-resources.c.o
[273/380] Compiling C object tests/test-combo-row.p/test-combo-row.c.o
[274/380] Linking target tests/test-carousel-indicator-dots
[275/380] Compiling C object tests/test-dialog.p/test-dialog.c.o
[276/380] Compiling C object tests/test-entry-row.p/test-entry-row.c.o
[277/380] Linking target tests/test-combo-row
[278/380] Linking target tests/test-easing
[279/380] Compiling C object tests/test-leaflet.p/meson-generated_.._adwaita-test-resources.c.o
[280/380] Compiling C object tests/test-message-dialog.p/meson-generated_.._adwaita-test-resources.c.o
[281/380] Compiling C object tests/test-expander-row.p/test-expander-row.c.o
[282/380] Compiling C object tests/test-header-bar.p/test-header-bar.c.o
[283/380] Linking target tests/test-entry-row
[284/380] Linking target tests/test-dialog
[285/380] Compiling C object tests/test-navigation-view.p/meson-generated_.._adwaita-test-resources.c.o
[286/380] Compiling C object tests/test-navigation-split-view.p/meson-generated_.._adwaita-test-resources.c.o
[287/380] Compiling C object tests/test-flap.p/test-flap.c.o
[288/380] Linking target tests/test-header-bar
[289/380] Linking target tests/test-expander-row
[290/380] Compiling C object tests/test-overlay-split-view.p/meson-generated_.._adwaita-test-resources.c.o
[291/380] Compiling C object tests/test-password-entry-row.p/meson-generated_.._adwaita-test-resources.c.o
[292/380] Generating src/Adw-1.gir with a custom command (wrapped by meson to set env)
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/glib/gutils.h:378: syntax error, unexpected INTEGER, expecting identifier in '  if ((__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 0); if (nth_bit < -1) G_PASTE (_g_boolean_var_, 0) = 1; else G_PASTE (_g_boolean_var_, 0) = 0; G_PASTE (_g_boolean_var_, 0); }), 0)))' at '0'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/glib/gutils.h:393: syntax error, unexpected INTEGER, expecting identifier in '  if (nth_bit < 0 || (__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 1); if (nth_bit > 8 * 8) G_PASTE (_g_boolean_var_, 1) = 1; else G_PASTE (_g_boolean_var_, 1) = 0; G_PASTE (_g_boolean_var_, 1); }), 0)))' at '1'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/glib/gutils.h:408: syntax error, unexpected INTEGER, expecting identifier in '  return (__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 2); if (number) G_PASTE (_g_boolean_var_, 2) = 1; else G_PASTE (_g_boolean_var_, 2) = 0; G_PASTE (_g_boolean_var_, 2); }), 1)) ?' at '2'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/glib/gstring.h:198: syntax error, unexpected INTEGER, expecting identifier in '  if ((__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 3); if (gstring != ' at '3'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/glib/gstring.h:220: syntax error, unexpected INTEGER, expecting identifier in '  if (__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 4); if (gstring == ' at '4'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/glib/gstring.h:223: syntax error, unexpected INTEGER, expecting identifier in '  if (__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 5); if (val == ' at '5'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/glib/gstring.h:231: syntax error, unexpected INTEGER, expecting identifier in '  if ((__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 6); if (gstring->len + len_unsigned < gstring->allocated_len) G_PASTE (_g_boolean_var_, 6) = 1; else G_PASTE (_g_boolean_var_, 6) = 0; G_PASTE (_g_boolean_var_, 6); }), 1)))' at '6'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/glib/gstring.h:234: syntax error, unexpected IF in '      if ((__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 7); if (val + len_unsigned <= end || val > end + len_unsigned) G_PASTE (_g_boolean_var_, 7) = 1; else G_PASTE (_g_boolean_var_, 7) = 0; G_PASTE (_g_boolean_var_, 7); }), 1)))' at 'if'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/glib/gstring.h:234: syntax error, unexpected INTEGER, expecting identifier in '      if ((__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 7); if (val + len_unsigned <= end || val > end + len_unsigned) G_PASTE (_g_boolean_var_, 7) = 1; else G_PASTE (_g_boolean_var_, 7) = 0; G_PASTE (_g_boolean_var_, 7); }), 1)))' at '7'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/gobject/gobject.h:819: syntax error, unexpected INTEGER, expecting identifier in '  do { if (__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 8); if ((((g_type_check_instance_is_fundamentally_a ((GTypeInstance*) ((weak_pointer)), (((GType) ((20) << (2))))))))) G_PASTE (_g_boolean_var_, 8) = 1; else G_PASTE (_g_boolean_var_, 8) = 0; G_PASTE (_g_boolean_var_, 8); }), 1)) ; else g_assertion_message (((gchar*) 0), "/nix/store/F13S3BC6QNA2Q4QMRGVQG1B4MCR1RZJP-glib-2.78.4-dev/include/glib-2.0/gobject/gobject.h", 819, ((const char*) (__func__)), "'" "G_IS_OBJECT (weak_pointer)" "' should be TRUE"); } while (0);' at '8'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/gobject/gobject.h:819: syntax error, unexpected ')', expecting identifier or '(' in '  do { if (__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 8); if ((((g_type_check_instance_is_fundamentally_a ((GTypeInstance*) ((weak_pointer)), (((GType) ((20) << (2))))))))) G_PASTE (_g_boolean_var_, 8) = 1; else G_PASTE (_g_boolean_var_, 8) = 0; G_PASTE (_g_boolean_var_, 8); }), 1)) ; else g_assertion_message (((gchar*) 0), "/nix/store/F13S3BC6QNA2Q4QMRGVQG1B4MCR1RZJP-glib-2.78.4-dev/include/glib-2.0/gobject/gobject.h", 819, ((const char*) (__func__)), "'" "G_IS_OBJECT (weak_pointer)" "' should be TRUE"); } while (0);' at ')'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/gobject/gobject.h:822: syntax error, unexpected INTEGER, expecting identifier in '  do { if (__builtin_expect (__extension__ ({ int G_PASTE (_g_boolean_var_, 9); if ((weak_pointer) == ' at '9'
/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/gobject/gobject.h:822: syntax error, unexpected ')', expecting identifier or '(' in '# 822 "/nix/store/f13s3bc6qna2q4qmrgvqg1b4mcr1rzjp-glib-2.78.4-dev/include/glib-2.0/gobject/gobject.h"' at ')'
[293/380] Compiling C object tests/test-leaflet.p/test-leaflet.c.o
[294/380] Compiling C object tests/test-preferences-dialog.p/meson-generated_.._adwaita-test-resources.c.o
[295/380] Compiling C object tests/test-preferences-group.p/meson-generated_.._adwaita-test-resources.c.o
[296/380] Compiling C object tests/test-navigation-split-view.p/test-navigation-split-view.c.o
[297/380] Linking target tests/test-flap
[298/380] Compiling C object tests/test-message-dialog.p/test-message-dialog.c.o
[299/380] Linking target tests/test-navigation-split-view
[300/380] Linking target tests/test-leaflet
[301/380] Compiling C object tests/test-preferences-page.p/meson-generated_.._adwaita-test-resources.c.o
[302/380] Compiling C object tests/test-password-entry-row.p/test-password-entry-row.c.o
[303/380] Compiling C object tests/test-overlay-split-view.p/test-overlay-split-view.c.o
[304/380] Compiling C object tests/test-preferences-group.p/test-preferences-group.c.o
[305/380] Generating src/Adw-1.typelib with a custom command
[306/380] Compiling C object tests/test-preferences-dialog.p/test-preferences-dialog.c.o
[307/380] Linking target tests/test-message-dialog
[308/380] Linking target tests/test-password-entry-row
[309/380] Compiling C object tests/test-preferences-window.p/meson-generated_.._adwaita-test-resources.c.o
[310/380] Generating src/libadwaita-1.vapi with a custom command
[311/380] Linking target tests/test-preferences-group
[312/380] Linking target tests/test-preferences-dialog
[313/380] Linking target tests/test-overlay-split-view
[314/380] Compiling C object tests/test-spin-row.p/meson-generated_.._adwaita-test-resources.c.o
[315/380] Compiling C object tests/test-navigation-view.p/test-navigation-view.c.o
[316/380] Compiling C object tests/test-split-button.p/meson-generated_.._adwaita-test-resources.c.o
[317/380] Compiling C object tests/test-preferences-row.p/meson-generated_.._adwaita-test-resources.c.o
[318/380] Compiling C object tests/test-preferences-page.p/test-preferences-page.c.o
[319/380] Compiling C object tests/test-preferences-row.p/test-preferences-row.c.o
[320/380] Compiling C object tests/test-preferences-window.p/test-preferences-window.c.o
[321/380] Compiling C object tests/test-squeezer.p/meson-generated_.._adwaita-test-resources.c.o
[322/380] Compiling C object tests/test-status-page.p/meson-generated_.._adwaita-test-resources.c.o
[323/380] Compiling C object tests/test-style-manager.p/meson-generated_.._adwaita-test-resources.c.o
[324/380] Linking target tests/test-preferences-page
[325/380] Linking target tests/test-navigation-view
[326/380] Linking target tests/test-preferences-window
[327/380] Linking target tests/test-preferences-row
[328/380] Compiling C object tests/test-squeezer.p/test-squeezer.c.o
[329/380] Compiling C object tests/test-switch-row.p/meson-generated_.._adwaita-test-resources.c.o
[330/380] Compiling C object tests/test-spin-row.p/test-spin-row.c.o
[331/380] Compiling C object tests/test-tab-bar.p/meson-generated_.._adwaita-test-resources.c.o
[332/380] Compiling C object tests/test-tab-overview.p/meson-generated_.._adwaita-test-resources.c.o
[333/380] Compiling C object tests/test-tab-button.p/meson-generated_.._adwaita-test-resources.c.o
[334/380] Compiling C object tests/test-switch-row.p/test-switch-row.c.o
[335/380] Compiling C object tests/test-status-page.p/test-status-page.c.o
[336/380] Compiling C object tests/test-style-manager.p/test-style-manager.c.o
[337/380] Compiling C object tests/test-split-button.p/test-split-button.c.o
[338/380] Compiling C object tests/test-tab-view.p/meson-generated_.._adwaita-test-resources.c.o
[339/380] Linking target tests/test-spin-row
[340/380] Linking target tests/test-squeezer
[341/380] Linking target tests/test-status-page
[342/380] Linking target tests/test-switch-row
[343/380] Linking target tests/test-split-button
[344/380] Compiling C object tests/test-tab-button.p/test-tab-button.c.o
[345/380] Linking target tests/test-style-manager
[346/380] Compiling C object tests/test-tab-bar.p/test-tab-bar.c.o
[347/380] Compiling C object tests/test-toast.p/meson-generated_.._adwaita-test-resources.c.o
[348/380] Compiling C object tests/test-timed-animation.p/meson-generated_.._adwaita-test-resources.c.o
[349/380] Compiling C object tests/test-toast-overlay.p/meson-generated_.._adwaita-test-resources.c.o
[350/380] Compiling C object tests/test-toolbar-view.p/meson-generated_.._adwaita-test-resources.c.o
[351/380] Linking target tests/test-tab-button
[352/380] Compiling C object tests/test-view-switcher-bar.p/meson-generated_.._adwaita-test-resources.c.o
[353/380] Compiling C object tests/test-view-switcher.p/meson-generated_.._adwaita-test-resources.c.o
[354/380] Linking target tests/test-tab-bar
[355/380] Compiling C object tests/test-tab-overview.p/test-tab-overview.c.o
[356/380] Compiling C object tests/test-window.p/meson-generated_.._adwaita-test-resources.c.o
[357/380] Compiling C object tests/test-toast-overlay.p/test-toast-overlay.c.o
[358/380] Compiling C object tests/test-toast.p/test-toast.c.o
[359/380] Linking target tests/test-tab-overview
[360/380] Compiling C object tests/test-timed-animation.p/test-timed-animation.c.o
[361/380] Linking target tests/test-toast-overlay
[362/380] Linking target tests/test-toast
[363/380] Compiling C object tests/test-view-switcher.p/test-view-switcher.c.o
[364/380] Compiling C object tests/test-window-title.p/meson-generated_.._adwaita-test-resources.c.o
[365/380] Compiling C object doc/tools/screenshot.p/meson-generated_.._screenshot-resources.c.o
[366/380] Linking target tests/test-timed-animation
[367/380] Compiling C object tests/test-view-switcher-bar.p/test-view-switcher-bar.c.o
[368/380] Compiling C object tests/test-window.p/test-window.c.o
[369/380] Compiling C object tests/test-toolbar-view.p/test-toolbar-view.c.o
[370/380] Linking target tests/test-view-switcher
[371/380] Compiling C object tests/test-window-title.p/test-window-title.c.o
[372/380] Compiling C object doc/tools/screenshot.p/screenshot.c.o
[373/380] Linking target tests/test-view-switcher-bar
[374/380] Linking target tests/test-window
[375/380] Linking target tests/test-toolbar-view
[376/380] Compiling C object tests/test-tab-view.p/test-tab-view.c.o
[377/380] Linking target tests/test-window-title
[378/380] Linking target doc/tools/screenshot
[379/380] Linking target tests/test-tab-view
[380/380] Generating doc/libadwaita-doc with a custom command
buildPhase completed in 1 minutes 46 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase
ninja: Entering directory `/build/source/build'
ninja: no work to do.
[1-12/53] 🌑 test-breakpoint                                0/30s
[K 1/53 Validate appstream file               [1;31mFAIL          [0m  0.17s   exit status 3
[1;31m>>> [0mMALLOC_PERTURB_=97 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/j0zwf8r96j07zgck73xxgcxy9dw95wx9-appstream-1.0.2/bin/appstreamcli validate --no-net --explain demo/data/org.gnome.Adwaita1.Demo.metainfo.xml
 ✀  
W: org.gnome.Adwaita1.Demo:7: developer-id-missing
   The `developer` element is missing an `id` property, containing a unique string ID for the
   developer. Consider adding a unique ID.

✘ Validation failed: warnings: 1, pedantic: 1


[2-12/53] 🌒 test-breakpoint                                0/30s
[K[2-13/53] 🌓 test-breakpoint                                0/30s
[K 2/53 test-action-row                       [1;32mOK            [0m  0.40s
[3-13/53] 🌔 test-breakpoint                                0/30s
[K[3-14/53] 🌕 test-breakpoint                                0/30s
[K 3/53 test-animation-target                 [1;32mOK            [0m  0.62s
 4/53 test-breakpoint                       [1;32mOK            [0m  0.60s
 5/53 test-breakpoint-bin                   [1;32mOK            [0m  0.47s
 6/53 test-banner                           [1;32mOK            [0m  0.61s
 7/53 test-avatar                           [1;32mOK            [0m  0.61s
 8/53 test-animation                        [1;32mOK            [0m  0.63s
 9/53 test-alert-dialog                     [1;32mOK            [0m  0.63s
10/53 test-application-window               [1;32mOK            [0m  0.62s
11/53 test-about-window                     [1;32mOK            [0m  0.64s
12/53 test-bin                              [1;32mOK            [0m  0.61s
13/53 test-about-dialog                     [1;32mOK            [0m  0.69s
[14/53] 🌖 test-button-content                              0/30s
[K[14-25/53] 🌗 test-leaflet                                  0/30s
[K[14-25/53] 🌘 test-leaflet                                  0/30s
[K14/53 test-button-content                   [1;32mOK            [0m  0.44s
[15-25/53] 🌑 test-leaflet                                  0/30s
[K[15-26/53] 🌒 test-leaflet                                  0/30s
[K15/53 test-flap                             [1;32mOK            [0m  0.27s
[16-26/53] 🌓 test-leaflet                                  0/30s
[K[16-27/53] 🌔 test-leaflet                                  0/30s
[K16/53 test-header-bar                       [1;32mOK            [0m  0.71s
17/53 test-entry-row                        [1;32mOK            [0m  0.72s
18/53 test-expander-row                     [1;32mOK            [0m  0.72s
19/53 test-combo-row                        [1;32mOK            [0m  0.74s
20/53 test-easing                           [1;32mOK            [0m  0.73s
21/53 test-carousel                         [1;32mOK            [0m  1.05s
22/53 test-carousel-indicator-lines         [1;32mOK            [0m  1.07s
23/53 test-dialog                           [1;32mOK            [0m  0.76s
24/53 test-leaflet                          [1;32mOK            [0m  0.73s
25/53 test-carousel-indicator-dots          [1;32mOK            [0m  1.10s
26/53 test-message-dialog                   [1;32mOK            [0m  0.61s
[27/53] 🌕 test-navigation-split-view                       0/30s
[K[27-38/53] 🌖 test-navigation-split-view                    0/30s
[K27/53 test-navigation-split-view            [1;32mOK            [0m  0.43s
[28-38/53] 🌗 test-squeezer                                 0/30s
[K[28-39/53] 🌘 test-squeezer                                 0/30s
[K28/53 test-overlay-split-view               [1;32mOK            [0m  0.16s
[29-39/53] 🌑 test-squeezer                                 0/30s
[K[29-40/53] 🌒 test-squeezer                                 0/30s
[K29/53 test-navigation-view                  [1;32mOK            [0m  0.21s
30/53 test-preferences-group                [1;32mOK            [0m  0.19s
31/53 test-preferences-dialog               [1;32mOK            [0m  0.19s
32/53 test-password-entry-row               [1;32mOK            [0m  0.20s
[33-40/53] 🌓 test-squeezer                                 0/30s
[K[33-44/53] 🌔 test-squeezer                                 0/30s
[K33/53 test-preferences-row                  [1;32mOK            [0m  0.21s
34/53 test-preferences-page                 [1;32mOK            [0m  0.21s
[35-44/53] 🌕 test-tab-overview                             0/30s
[K35/53 test-spin-row                         [1;32mOK            [0m  0.21s
36/53 test-split-button                     [1;32mOK            [0m  0.20s
37/53 test-squeezer                         [1;32mOK            [0m  0.20s
38/53 test-status-page                      [1;32mOK            [0m  0.17s
[39-46/53] 🌖 test-tab-overview                             0/30s
[K[39-50/53] 🌗 test-tab-overview                             0/30s
[K39/53 test-preferences-window               [1;32mOK            [0m  0.27s
[40-50/53] 🌘 test-tab-overview                             0/30s
[K[40-51/53] 🌑 test-tab-overview                             0/30s
[K40/53 test-switch-row                       [1;32mOK            [0m  0.15s
[41-51/53] 🌒 test-tab-overview                             0/30s
[K[41-52/53] 🌓 test-tab-overview                             0/30s
[K41/53 test-view-switcher-bar                [1;32mOK            [0m  0.64s
42/53 test-toast-overlay                    [1;32mOK            [0m  0.67s
43/53 test-tab-button                       [1;32mOK            [0m  0.72s
44/53 test-view-switcher                    [1;32mOK            [0m  0.66s
45/53 test-toolbar-view                     [1;32mOK            [0m  0.67s
46/53 test-tab-bar                          [1;32mOK            [0m  0.73s
47/53 test-tab-overview                     [1;32mOK            [0m  0.72s
48/53 test-tab-view                         [1;32mOK            [0m  0.71s
49/53 test-toast                            [1;32mOK            [0m  0.69s
50/53 test-timed-animation                  [1;32mOK            [0m  0.70s
51/53 test-style-manager                    [1;32mOK            [0m  0.76s
[52/53] 🌔 test-window                                      0/30s
[K[52-53/53] 🌕 test-window                                   0/30s
[K52/53 test-window                           [1;32mOK            [0m  0.56s
[53/53] 🌖 test-window-title                                0/30s
[K53/53 test-window-title                     [1;32mOK            [0m  0.18s

Summary of Failures:

 1/53 Validate appstream file       [1;31mFAIL          [0m  0.17s   exit status 3

Ok:                 52  
Expected Fail:      0   
Fail:               1   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0   

Full log written to /build/source/build/meson-logs/testlog.txt
```
### Additional context

`nixpkgs` rev: 19cbff58383a4ae384dea4d1d0c823d72b49d614

### Notify maintainers

@dotlambda @bobby285271 @hedning @jtojnar @dasj19 @amaxine

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-zen1, NixOS, 24.05 (Uakari), 24.05.20240315.9af9c1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kiara): `"home-manager"`
 - channels(root): `""`
 - nixpkgs: `/run/current-system/nixpkgs`
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298884
