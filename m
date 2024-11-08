From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xdg-desktop-portal
Date: Fri, 08 Nov 2024 14:53:49 +0000
Message-ID: <354510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354510
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *xdg-desktop-portal*

### Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/q57sw54lhazx5m71iqf5kcg1zqa0zszz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/gg8fzwvdl71hbgdwqawbz4dmphkdqvd8-icon-validator.patch
patching file src/validate-icon.c
Hunk #1 succeeded at 169 (offset 6 lines).
Hunk #2 succeeded at 189 (offset 6 lines).
Hunk #3 succeeded at 232 (offset 6 lines).
applying patch /nix/store/l15mv3xixg5pawbv576k9kwcw3mydd0r-installed-tests-path.patch
patching file meson.build
Hunk #1 succeeded at 39 (offset -1 lines).
patching file meson_options.txt
Hunk #1 succeeded at 42 (offset 4 lines).
applying patch /nix/store/4i1yysm0x2hd8bqx769n2ygx34g7hlpn-nix-pkgdatadir-env.patch
patching file src/portal-impl.c
applying patch /nix/store/7ib6j36ia10b6wb6fqaz3cs7csfsj31h-trash-test.patch
patching file tests/test_trash.py
applying patch /nix/store/nvvvcs2ab1rh32nsfvp3xq1nn2x3baxy-installed-tests-share.patch
patching file tests/share/applications/meson.build
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4 --libdir=/nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/lib --libexecdir=/nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/libexec --bindir=/nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/bin --sbindir=/nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/sbin --includedir=/nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/include --mandir=/nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/share/man --infodir=/nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/share/info --localedir=/nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain --sysconfdir=/etc -Dinstalled-tests=true -Dinstalled_test_prefix=/nix/store/xbmfzr9ddnxzjxz1mk7a7yc11ksiyrjd-xdg-desktop-portal-1.18.4-installedTests -Dsystemd=enabled
The Meson build system
Version: 1.5.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: xdg-desktop-portal
Project version: 1.18.4
C compiler for the host machine: gcc (gcc 13.3.0 "gcc (GCC) 13.3.0")
C linker for the host machine: gcc ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/946chn5ja4yrvnnc5izwv792cc57xpy8-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency flatpak found: YES 1.14.10
Compiler for C supports arguments -Wno-unused-parameter: YES 
Compiler for C supports arguments -Wno-sign-compare: YES 
Compiler for C supports arguments -Wno-missing-field-initializers: YES 
Checking for function "renameat2" : YES 
Has header "sys/vfs.h" : YES 
Has header "sys/mount.h" : YES 
Has header "sys/statfs.h" : YES 
Has header "sys/xattr.h" : YES 
Has header "sys/extattr.h" : NO 
Run-time dependency glib-2.0 found: YES 2.82.1
Run-time dependency gio-2.0 found: YES 2.82.1
Run-time dependency gio-unix-2.0 found: YES 2.82.1
Run-time dependency json-glib-1.0 found: YES 1.10.0
Run-time dependency fuse3 found: YES 3.16.2
Run-time dependency gdk-pixbuf-2.0 found: YES 2.42.12
Run-time dependency libgeoclue-2.0 found: YES 2.7.2
Run-time dependency libportal found: YES 0.8.1
Run-time dependency libpipewire-0.3 found: YES 1.2.5
Run-time dependency libsystemd found: YES 256
Program /nix/store/9kbap4lacz7lqf7vrdddfbmgivhshdk9-bubblewrap-0.10.0/bin/bwrap found: YES (/nix/store/9kbap4lacz7lqf7vrdddfbmgivhshdk9-bubblewrap-0.10.0/bin/bwrap)
Program xmlto found: YES (/nix/store/45185pvxniqphh90i41zr67njxh521ma-xmlto-0.0.29/bin/xmlto)
Program rst2man found: YES (/nix/store/f4qa764h0zswpjc9ipl1jmx6vx6k8i9g-python3.12-docutils-0.21.2/bin/rst2man)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/glib-compile-resources found: YES (/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/glib-compile-resources)
Configuring xdg-desktop-portal.service using configuration
Configuring org.freedesktop.portal.Desktop.service using configuration
Configuring xdg-desktop-portal-rewrite-launchers.service using configuration
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen)
Configuring xdg-permission-store.service using configuration
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/bin/gdbus-codegen)
Configuring xdg-document-portal.service using configuration
Configuring org.freedesktop.portal.Documents.service using configuration
Configuring org.freedesktop.impl.portal.PermissionStore.service using configuration
Configuring test.portal using configuration
Configuring limited.portal using configuration
Configuring org.freedesktop.portal.Documents.service using configuration
Configuring org.freedesktop.impl.portal.PermissionStore.service using configuration
Program pytest found: YES (/nix/store/vjbdfb8y58mmnlv8wxf6hlacfz6zih03-python3.12-pytest-8.3.3/bin/pytest)
Program python3 (dbus, dbusmock, gi) found: YES (/nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/bin/python3) modules: dbus, dbusmock, gi
Program python3 (xdist) found: NO
Configuring testdb.test using configuration
Configuring test-doc-portal.test using configuration
Configuring test-document-fuse.sh.test using configuration
Configuring test-permission-store.test using configuration
Configuring test-xdp-utils.test using configuration
Configuring test-portals-account.test using configuration
Configuring test-portals-background.test using configuration
Configuring test-portals-camera.test using configuration
Configuring test-portals-color.test using configuration
Configuring test-portals-email.test using configuration
Configuring test-portals-inhibit.test using configuration
Configuring test-portals-location.test using configuration
Configuring test-portals-notification.test using configuration
Configuring test-portals-openfile.test using configuration
Configuring test-portals-openuri.test using configuration
Configuring test-portals-prepareprint.test using configuration
Configuring test-portals-print.test using configuration
Configuring test-portals-savefile.test using configuration
Configuring test-portals-screenshot.test using configuration
Configuring test-portals-trash.test using configuration
Configuring test-portals-wallpaper.test using configuration
Configuring test-limited-openfile.test using configuration
Configuring test-limited-savefile.test using configuration
Program msgfmt found: YES (/nix/store/rv0w5c2wp24a2s7yfhqqk7w23k2j90kx-gettext-0.21.1/bin/msgfmt)
Program msginit found: YES (/nix/store/rv0w5c2wp24a2s7yfhqqk7w23k2j90kx-gettext-0.21.1/bin/msginit)
Program msgmerge found: YES (/nix/store/rv0w5c2wp24a2s7yfhqqk7w23k2j90kx-gettext-0.21.1/bin/msgmerge)
Program xgettext found: YES (/nix/store/rv0w5c2wp24a2s7yfhqqk7w23k2j90kx-gettext-0.21.1/bin/xgettext)
Configuring portal-docs.xml using configuration
Configuring portals.conf.rst using configuration
Configuring config.h using configuration
Build targets in project: 65
NOTICE: Future-deprecated features used:
 * 0.62.0: {'pkgconfig.generate variable for builtin directories'}

xdg-desktop-portal 1.18.4

  Directories
    DBus service dir            : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/share/dbus-1/services
    Flatpak interfaces dir      : /nix/store/xpn27lrz7cyhnrq3zgz094syb2mww4x8-flatpak-1.14.10/share/dbus-1/interfaces/
    systemd user unit dir       : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/lib/systemd/user
    Installed tests dir         : /nix/store/xbmfzr9ddnxzjxz1mk7a7yc11ksiyrjd-xdg-desktop-portal-1.18.4-installedTests/libexec/installed-tests/xdg-desktop-portal

  Optional builds
    Enable docbook documentation: YES
    Enable libsystemd support   : YES
    Enable geoclue support      : YES
    Enable libportal support    : YES
    Enable installed tests:     : YES
    Enable python test suite    : YES
    Build man pages             : YES
    Build flatpak interfaces    : YES
    Sandboxed image validation  : YES

  User defined options
    auto_features               : enabled
    bindir                      : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/bin
    buildtype                   : plain
    includedir                  : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/include
    infodir                     : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/share/info
    libdir                      : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/lib
    libexecdir                  : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/libexec
    localedir                   : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/share/locale
    mandir                      : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/share/man
    prefix                      : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4
    sbindir                     : /nix/store/58r9rapfvgglpwbisymbv3r2bvn37c1c-xdg-desktop-portal-1.18.4/sbin
    sysconfdir                  : /etc
    wrap_mode                   : nodownload
    installed-tests             : true
    installed_test_prefix       : /nix/store/xbmfzr9ddnxzjxz1mk7a7yc11ksiyrjd-xdg-desktop-portal-1.18.4-installedTests
    systemd                     : enabled

Found ninja-1.12.1 at /nix/store/m5d2zsm9252fdr825lahyqxpn2av8136-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/209] Generating src/xdg-desktop-resources_h with a custom command
[2/209] Generating src/xdg-desktop-resources_c with a custom command
[3/209] Generating gdbus header src/geoclue-dbus.h
[4/209] Generating gdbus header src/xdp-background-dbus.h
[5/209] Generating gdbus source src/geoclue-dbus.c
[6/209] Generating gdbus source src/xdp-background-dbus.c
[7/209] Generating gdbus source document-portal/document-portal-dbus.c
[8/209] Generating gdbus docbook src/xdp-background-dbus-docbook
[9/209] Generating gdbus header document-portal/document-portal-dbus.h
[10/209] Generating gdbus header document-portal/permission-store-dbus.h
[11/209] Generating gdbus source document-portal/permission-store-dbus.c
[12/209] Generating gdbus header src/xdp-dbus.h
[13/209] Generating gdbus header src/xdp-impl-dbus.h
[14/209] Generating gdbus docbook src/xdp-impl-dbus-docbook
[15/209] Generating gdbus docbook src/xdp-dbus-docbook
[16/209] Generating gdbus source src/xdp-impl-dbus.c
[17/209] Generating gdbus source src/xdp-dbus.c
[18/209] Compiling C object src/xdg-desktop-portal-rewrite-launchers.p/glib-backports.c.o
[19/209] Compiling C object src/xdg-desktop-portal-validate-icon.p/validate-icon.c.o
[20/209] Compiling C object tests/testdb.p/.._document-portal_gvdb_gvdb-reader.c.o
[21/209] Compiling C object document-portal/xdg-permission-store.p/permission-store.c.o
[22/209] Compiling C object tests/testdb.p/.._document-portal_permission-db.c.o
[23/209] Compiling C object src/xdg-desktop-portal-rewrite-launchers.p/rewrite-launchers.c.o
[24/209] Compiling C object tests/testdb.p/.._document-portal_gvdb_gvdb-builder.c.o
[25/209] Compiling C object tests/testdb.p/testdb.c.o
[26/209] Compiling C object src/xdg-desktop-portal.p/meson-generated_.._xdg-desktop-resources.c.o
[27/209] Compiling C object document-portal/xdg-permission-store.p/xdg-permission-store.c.o
[28/209] Compiling C object document-portal/xdg-permission-store.p/permission-db.c.o
[29/209] Compiling C object src/xdg-desktop-portal.p/background-monitor.c.o
[30/209] Compiling C object src/xdg-desktop-portal.p/call.c.o
[31/209] Compiling C object tests/test-doc-portal.p/meson-generated_.._.._document-portal_document-portal-dbus.c.o
[32/209] Compiling C object src/xdg-desktop-portal.p/device.c.o
[33/209] Compiling C object src/xdg-desktop-portal.p/background.c.o
[34/209] Compiling C object src/xdg-desktop-portal.p/meson-generated_.._xdp-background-dbus.c.o
[35/209] Compiling C object src/xdg-desktop-portal.p/meson-generated_.._geoclue-dbus.c.o
[36/209] Compiling C object src/xdg-desktop-portal.p/clipboard.c.o
[37/209] Compiling C object document-portal/xdg-permission-store.p/meson-generated_.._permission-store-dbus.c.o
[38/209] Compiling C object src/xdg-desktop-portal.p/documents.c.o
[39/209] Compiling C object src/xdg-desktop-portal.p/account.c.o
[40/209] Compiling C object src/xdg-desktop-portal.p/glib-backports.c.o
[41/209] Compiling C object src/xdg-desktop-portal.p/flatpak-instance.c.o
[42/209] Compiling C object src/xdg-desktop-portal.p/gamemode.c.o
[43/209] Compiling C object src/xdg-desktop-portal.p/email.c.o
[44/209] Compiling C object src/xdg-desktop-portal.p/camera.c.o
[45/209] Compiling C object src/xdg-desktop-portal.p/network-monitor.c.o
[46/209] Compiling C object src/xdg-desktop-portal.p/dynamic-launcher.c.o
[47/209] Compiling C object src/xdg-desktop-portal.p/memory-monitor.c.o
[48/209] Compiling C object src/xdg-desktop-portal.p/notification.c.o
[49/209] Compiling C object src/xdg-desktop-portal.p/permissions.c.o
[50/209] Compiling C object src/xdg-desktop-portal.p/input-capture.c.o
[51/209] Compiling C object src/xdg-desktop-portal.p/global-shortcuts.c.o
[52/209] Compiling C object document-portal/xdg-permission-store.p/.._src_xdp-utils.c.o
In file included from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib.h:56,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-types.h:32,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-glib.h:29,
                 from ../src/xdp-utils.c:23:
../src/xdp-utils.c: In function 'xdp_app_info_remap_path':
/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstrfuncs.h:170:38: warning: 'strlen' reading 1 or more bytes from a region of size 0 [-Wstringop-overread]
  170 |             const size_t __str_len = strlen (_G_STR_NONNULL (__str));         \
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/xdp-utils.c:518:40: note: in expansion of macro 'g_str_has_prefix'
  518 |       else if (runtime_path != NULL && g_str_has_prefix (path, "/usr/"))
      |                                        ^~~~~~~~~~~~~~~~
cc1: note: source object is likely at address zero
[53/209] Compiling C object src/xdg-desktop-portal.p/proxy-resolver.c.o
[54/209] Compiling C object src/xdg-desktop-portal.p/pipewire.c.o
[55/209] Compiling C object src/xdg-desktop-portal.p/power-profile-monitor.c.o
[56/209] Compiling C object src/xdg-desktop-portal.p/open-uri.c.o
[57/209] Compiling C object src/xdg-desktop-portal.p/inhibit.c.o
[58/209] Compiling C object src/xdg-desktop-portal.p/file-chooser.c.o
[59/209] Compiling C object src/xdg-desktop-portal.p/realtime.c.o
[60/209] Compiling C object src/xdg-desktop-portal.p/settings.c.o
[61/209] Compiling C object src/xdg-desktop-portal.p/screenshot.c.o
[62/209] Compiling C object src/xdg-desktop-portal.p/request.c.o
[63/209] Compiling C object src/xdg-desktop-portal.p/screen-cast.c.o
[64/209] Compiling C object src/xdg-desktop-portal.p/secret.c.o
[65/209] Compiling C object src/xdg-desktop-portal.p/restore-token.c.o
[66/209] Compiling C object src/xdg-desktop-portal.p/trash.c.o
[67/209] Compiling C object src/xdg-desktop-portal.p/portal-impl.c.o
[68/209] Compiling C object src/xdg-desktop-portal.p/print.c.o
[69/209] Compiling C object src/xdg-desktop-portal.p/sd-escape.c.o
[70/209] Compiling C object src/xdg-desktop-portal.p/session.c.o
[71/209] Compiling C object document-portal/xdg-permission-store.p/gvdb_gvdb-reader.c.o
[72/209] Compiling C object src/xdg-desktop-portal.p/remote-desktop.c.o
[73/209] Compiling C object document-portal/xdg-permission-store.p/gvdb_gvdb-builder.c.o
[74/209] Compiling C object src/xdg-desktop-portal.p/location.c.o
[75/209] Compiling C object document-portal/xdg-permission-store.p/.._src_sd-escape.c.o
[76/209] Compiling C object src/xdg-desktop-portal.p/wallpaper.c.o
[77/209] Compiling C object src/xdg-desktop-portal.p/xdg-desktop-portal.c.o
[78/209] Compiling C object document-portal/xdg-document-portal.p/gvdb_gvdb-reader.c.o
[79/209] Compiling C object document-portal/xdg-document-portal.p/.._src_sd-escape.c.o
[80/209] Compiling C object src/xdg-desktop-portal.p/xdp-utils.c.o
In file included from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib.h:56,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-types.h:32,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-glib.h:29,
                 from ../src/xdp-utils.c:23:
../src/xdp-utils.c: In function 'xdp_app_info_remap_path':
/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstrfuncs.h:170:38: warning: 'strlen' reading 1 or more bytes from a region of size 0 [-Wstringop-overread]
  170 |             const size_t __str_len = strlen (_G_STR_NONNULL (__str));         \
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/xdp-utils.c:518:40: note: in expansion of macro 'g_str_has_prefix'
  518 |       else if (runtime_path != NULL && g_str_has_prefix (path, "/usr/"))
      |                                        ^~~~~~~~~~~~~~~~
cc1: note: source object is likely at address zero
[81/209] Compiling C object document-portal/xdg-document-portal.p/document-store.c.o
[82/209] Compiling C object document-portal/xdg-document-portal.p/file-transfer.c.o
[83/209] Compiling C object document-portal/xdg-document-portal.p/gvdb_gvdb-builder.c.o
[84/209] Compiling C object tests/test-doc-portal.p/can-use-fuse.c.o
[85/209] Compiling C object document-portal/xdg-document-portal.p/permission-db.c.o
[86/209] Compiling C object tests/test-doc-portal.p/utils.c.o
[87/209] Compiling C object tests/test-backends.p/backend_test-backends.c.o
[88/209] Compiling C object document-portal/xdg-document-portal.p/meson-generated_.._permission-store-dbus.c.o
[89/209] Compiling C object tests/test-backends.p/backend_access.c.o
[90/209] Compiling C object tests/test-backends.p/backend_appchooser.c.o
[91/209] Compiling C object tests/test-backends.p/backend_session.c.o
[92/209] Compiling C object tests/test-backends.p/backend_account.c.o
[93/209] Compiling C object tests/test-backends.p/backend_background.c.o
[94/209] Compiling C object document-portal/xdg-document-portal.p/meson-generated_.._document-portal-dbus.c.o
[95/209] Compiling C object tests/test-backends.p/backend_request.c.o
[96/209] Compiling C object tests/test-backends.p/meson-generated_.._.._document-portal_document-portal-dbus.c.o
[97/209] Compiling C object tests/test-backends.p/backend_inhibit.c.o
[98/209] Compiling C object tests/test-backends.p/backend_lockdown.c.o
[99/209] Compiling C object tests/test-backends.p/backend_notification.c.o
[100/209] Compiling C object document-portal/xdg-document-portal.p/document-portal.c.o
[101/209] Compiling C object document-portal/xdg-document-portal.p/.._src_xdp-utils.c.o
In file included from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib.h:56,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-types.h:32,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-glib.h:29,
                 from ../src/xdp-utils.c:23:
../src/xdp-utils.c: In function 'xdp_app_info_remap_path':
/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstrfuncs.h:170:38: warning: 'strlen' reading 1 or more bytes from a region of size 0 [-Wstringop-overread]
  170 |             const size_t __str_len = strlen (_G_STR_NONNULL (__str));         \
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/xdp-utils.c:518:40: note: in expansion of macro 'g_str_has_prefix'
  518 |       else if (runtime_path != NULL && g_str_has_prefix (path, "/usr/"))
      |                                        ^~~~~~~~~~~~~~~~
cc1: note: source object is likely at address zero
[102/209] Compiling C object tests/test-backends.p/backend_screenshot.c.o
[103/209] Compiling C object tests/test-backends.p/backend_settings.c.o
[104/209] Compiling C object tests/test-backends.p/backend_email.c.o
[105/209] Compiling C object tests/test-doc-portal.p/test-doc-portal.c.o
[106/209] Compiling C object tests/test-backends.p/backend_filechooser.c.o
[107/209] Compiling C object tests/test-backends.p/backend_print.c.o
[108/209] Compiling C object tests/test-backends.p/glib-backports.c.o
[109/209] Compiling C object tests/test-backends.p/backend_wallpaper.c.o
[110/209] Compiling C object tests/test-portals.p/.._src_sd-escape.c.o
[111/209] Compiling C object tests/test-portals.p/utils.c.o
[112/209] Compiling C object document-portal/xdg-document-portal.p/document-portal-fuse.c.o
[113/209] Compiling C object tests/test-portals.p/background.c.o
[114/209] Compiling C object tests/test-portals.p/meson-generated_.._.._document-portal_permission-store-dbus.c.o
[115/209] Compiling C object tests/test-portals.p/email.c.o
[116/209] Compiling C object tests/test-portals.p/account.c.o
[117/209] Compiling C object tests/test-portals.p/inhibit.c.o
[118/209] Compiling C object tests/test-portals.p/camera.c.o
[119/209] Compiling C object tests/test-portals.p/location.c.o
[120/209] Compiling C object tests/test-portals.p/trash.c.o
[121/209] Compiling C object tests/test-portals.p/screenshot.c.o
[122/209] Compiling C object tests/test-portals.p/test-portals.c.o
[123/209] Compiling C object tests/test-portals.p/filechooser.c.o
[124/209] Compiling C object tests/test-portals.p/glib-backports.c.o
[125/209] Compiling C object tests/test-portals.p/notification.c.o
[126/209] Compiling C object tests/test-portals.p/wallpaper.c.o
[127/209] Compiling C object tests/test-portals.p/openuri.c.o
[128/209] Compiling C object tests/limited-portals.p/.._src_sd-escape.c.o
[129/209] Compiling C object tests/limited-portals.p/meson-generated_.._.._document-portal_permission-store-dbus.c.o
[130/209] Compiling C object tests/limited-portals.p/background.c.o
[131/209] Compiling C object tests/limited-portals.p/utils.c.o
[132/209] Compiling C object tests/limited-portals.p/account.c.o
[133/209] Compiling C object tests/test-portals.p/print.c.o
[134/209] Compiling C object tests/limited-portals.p/limited-portals.c.o
[135/209] Compiling C object tests/limited-portals.p/camera.c.o
[136/209] Compiling C object tests/limited-portals.p/email.c.o
[137/209] Compiling C object tests/limited-portals.p/location.c.o
[138/209] Compiling C object tests/limited-portals.p/trash.c.o
[139/209] Compiling C object tests/test-portals.p/.._src_xdp-utils.c.o
In file included from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib.h:56,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-types.h:32,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-glib.h:29,
                 from ../src/xdp-utils.c:23:
../src/xdp-utils.c: In function 'xdp_app_info_remap_path':
/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstrfuncs.h:170:38: warning: 'strlen' reading 1 or more bytes from a region of size 0 [-Wstringop-overread]
  170 |             const size_t __str_len = strlen (_G_STR_NONNULL (__str));         \
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/xdp-utils.c:518:40: note: in expansion of macro 'g_str_has_prefix'
  518 |       else if (runtime_path != NULL && g_str_has_prefix (path, "/usr/"))
      |                                        ^~~~~~~~~~~~~~~~
cc1: note: source object is likely at address zero
[140/209] Compiling C object tests/limited-portals.p/glib-backports.c.o
[141/209] Compiling C object tests/limited-portals.p/filechooser.c.o
[142/209] Compiling C object tests/limited-portals.p/inhibit.c.o
[143/209] Compiling C object tests/limited-portals.p/screenshot.c.o
[144/209] Compiling C object tests/limited-portals.p/print.c.o
[145/209] Compiling C object tests/limited-portals.p/notification.c.o
[146/209] Compiling C object tests/test-permission-store.p/test-permission-store.c.o
[147/209] Compiling C object tests/test-permission-store.p/.._src_sd-escape.c.o
[148/209] Compiling C object tests/test-permission-store.p/utils.c.o
[149/209] Compiling C object tests/limited-portals.p/wallpaper.c.o
[150/209] Compiling C object tests/limited-portals.p/openuri.c.o
[151/209] Compiling C object tests/test-xdp-utils.p/test-xdp-utils.c.o
[152/209] Compiling C object tests/test-xdp-utils.p/utils.c.o
[153/209] Compiling C object tests/test-xdp-utils.p/.._src_sd-escape.c.o
[154/209] Linking target src/xdg-desktop-portal-rewrite-launchers
[155/209] Linking target src/xdg-desktop-portal-validate-icon
[156/209] Building translation po/be/LC_MESSAGES/xdg-desktop-portal-be.mo
[157/209] Building translation po/ca/LC_MESSAGES/xdg-desktop-portal-ca.mo
[158/209] Building translation po/cs/LC_MESSAGES/xdg-desktop-portal-cs.mo
[159/209] Building translation po/da/LC_MESSAGES/xdg-desktop-portal-da.mo
[160/209] Building translation po/de/LC_MESSAGES/xdg-desktop-portal-de.mo
[161/209] Building translation po/en_GB/LC_MESSAGES/xdg-desktop-portal-en_GB.mo
[162/209] Linking target document-portal/xdg-permission-store
[163/209] Building translation po/es/LC_MESSAGES/xdg-desktop-portal-es.mo
[164/209] Building translation po/fr/LC_MESSAGES/xdg-desktop-portal-fr.mo
[165/209] Building translation po/gl/LC_MESSAGES/xdg-desktop-portal-gl.mo
[166/209] Linking target tests/testdb
[167/209] Building translation po/he/LC_MESSAGES/xdg-desktop-portal-he.mo
[168/209] Compiling C object tests/test-permission-store.p/meson-generated_.._.._document-portal_permission-store-dbus.c.o
[169/209] Linking target document-portal/xdg-document-portal
[170/209] Linking target tests/test-doc-portal
[171/209] Building translation po/hi/LC_MESSAGES/xdg-desktop-portal-hi.mo
[172/209] Building translation po/hr/LC_MESSAGES/xdg-desktop-portal-hr.mo
[173/209] Building translation po/hu/LC_MESSAGES/xdg-desktop-portal-hu.mo
[174/209] Building translation po/id/LC_MESSAGES/xdg-desktop-portal-id.mo
[175/209] Building translation po/it/LC_MESSAGES/xdg-desktop-portal-it.mo
[176/209] Building translation po/ka/LC_MESSAGES/xdg-desktop-portal-ka.mo
[177/209] Building translation po/lt/LC_MESSAGES/xdg-desktop-portal-lt.mo
[178/209] Building translation po/nl/LC_MESSAGES/xdg-desktop-portal-nl.mo
[179/209] Building translation po/oc/LC_MESSAGES/xdg-desktop-portal-oc.mo
[180/209] Building translation po/pl/LC_MESSAGES/xdg-desktop-portal-pl.mo
[181/209] Building translation po/pt/LC_MESSAGES/xdg-desktop-portal-pt.mo
[182/209] Building translation po/pt_BR/LC_MESSAGES/xdg-desktop-portal-pt_BR.mo
[183/209] Building translation po/ro/LC_MESSAGES/xdg-desktop-portal-ro.mo
[184/209] Building translation po/ru/LC_MESSAGES/xdg-desktop-portal-ru.mo
[185/209] Building translation po/sk/LC_MESSAGES/xdg-desktop-portal-sk.mo
[186/209] Building translation po/sr/LC_MESSAGES/xdg-desktop-portal-sr.mo
[187/209] Building translation po/uk/LC_MESSAGES/xdg-desktop-portal-uk.mo
[188/209] Building translation po/sv/LC_MESSAGES/xdg-desktop-portal-sv.mo
[189/209] Building translation po/zh_CN/LC_MESSAGES/xdg-desktop-portal-zh_CN.mo
[190/209] Building translation po/tr/LC_MESSAGES/xdg-desktop-portal-tr.mo
[191/209] Building translation po/zh_TW/LC_MESSAGES/xdg-desktop-portal-zh_TW.mo
[192/209] Compiling C object tests/test-permission-store.p/.._src_xdp-utils.c.o
In file included from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib.h:56,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-types.h:32,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-glib.h:29,
                 from ../src/xdp-utils.c:23:
../src/xdp-utils.c: In function 'xdp_app_info_remap_path':
/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstrfuncs.h:170:38: warning: 'strlen' reading 1 or more bytes from a region of size 0 [-Wstringop-overread]
  170 |             const size_t __str_len = strlen (_G_STR_NONNULL (__str));         \
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/xdp-utils.c:518:40: note: in expansion of macro 'g_str_has_prefix'
  518 |       else if (runtime_path != NULL && g_str_has_prefix (path, "/usr/"))
      |                                        ^~~~~~~~~~~~~~~~
cc1: note: source object is likely at address zero
[193/209] Linking target tests/test-permission-store
[194/209] Generating doc/man-portals.conf with a custom command (wrapped by meson to capture output)
[195/209] Compiling C object tests/test-xdp-utils.p/.._src_xdp-utils.c.o
In file included from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib.h:56,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-types.h:32,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-glib.h:29,
                 from ../src/xdp-utils.c:23:
../src/xdp-utils.c: In function 'xdp_app_info_remap_path':
/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstrfuncs.h:170:38: warning: 'strlen' reading 1 or more bytes from a region of size 0 [-Wstringop-overread]
  170 |             const size_t __str_len = strlen (_G_STR_NONNULL (__str));         \
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/xdp-utils.c:518:40: note: in expansion of macro 'g_str_has_prefix'
  518 |       else if (runtime_path != NULL && g_str_has_prefix (path, "/usr/"))
      |                                        ^~~~~~~~~~~~~~~~
cc1: note: source object is likely at address zero
[196/209] Compiling C object tests/limited-portals.p/.._src_xdp-utils.c.o
In file included from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib.h:56,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:30,
                 from /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-types.h:32,
                 from /nix/store/74cdhymbmjph1519d4z54n2hdx5zl9mm-json-glib-1.10.0-dev/include/json-glib-1.0/json-glib/json-glib.h:29,
                 from ../src/xdp-utils.c:23:
../src/xdp-utils.c: In function 'xdp_app_info_remap_path':
/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gstrfuncs.h:170:38: warning: 'strlen' reading 1 or more bytes from a region of size 0 [-Wstringop-overread]
  170 |             const size_t __str_len = strlen (_G_STR_NONNULL (__str));         \
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/xdp-utils.c:518:40: note: in expansion of macro 'g_str_has_prefix'
  518 |       else if (runtime_path != NULL && g_str_has_prefix (path, "/usr/"))
      |                                        ^~~~~~~~~~~~~~~~
cc1: note: source object is likely at address zero
[197/209] Linking target tests/test-xdp-utils
[198/209] Compiling C object src/xdg-desktop-portal.p/meson-generated_.._xdp-impl-dbus.c.o
[199/209] Compiling C object tests/test-portals.p/meson-generated_.._.._src_xdp-impl-dbus.c.o
[200/209] Compiling C object tests/test-backends.p/meson-generated_.._.._src_xdp-impl-dbus.c.o
[201/209] Linking target tests/test-backends
[202/209] Compiling C object src/xdg-desktop-portal.p/meson-generated_.._xdp-dbus.c.o
[203/209] Linking target src/xdg-desktop-portal
[204/209] Generating doc/html with a custom command
[205/209] Compiling C object tests/limited-portals.p/meson-generated_.._.._src_xdp-impl-dbus.c.o
[206/209] Compiling C object tests/limited-portals.p/meson-generated_.._.._src_xdp-dbus.c.o
[207/209] Linking target tests/limited-portals
[208/209] Compiling C object tests/test-portals.p/meson-generated_.._.._src_xdp-dbus.c.o
[209/209] Linking target tests/test-portals
buildPhase completed in 1 minutes 10 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
mesonCheckPhase flags: ''
 1/28 xdg-desktop-portal / testdb                                     OK               0.08s   3 subtests passed
 2/28 xdg-desktop-portal / test-doc-portal                            SKIP             0.04s   0 subtests passed
 3/28 xdg-desktop-portal:portals / test-portals-account               OK               2.83s   7 subtests passedsed
 4/28 xdg-desktop-portal:portals / test-portals-background            OK               1.87s   5 subtests passedsed
 5/28 xdg-desktop-portal:portals / test-portals-camera                OK               2.22s   9 subtests passedsed
 6/28 xdg-desktop-portal:portals / test-portals-color                 OK               2.21s   5 subtests passedsed
 7/28 xdg-desktop-portal:portals / test-portals-email                 OK               2.73s   9 subtests passedsed
 8/28 xdg-desktop-portal:portals / test-portals-inhibit               OK               3.11s   7 subtests passedsed
 9/28 xdg-desktop-portal:portals / test-portals-location              OK               1.56s   1 subtests passedsed
10/28 xdg-desktop-portal:portals / test-portals-notification          OK               2.42s   6 subtests passedsed
11/28 xdg-desktop-portal:portals / test-portals-openfile              OK               3.36s   15 subtests passedsed
12/28 xdg-desktop-portal:portals / test-portals-openuri               OK               2.75s   8 subtests passedsed
13/28 xdg-desktop-portal:portals / test-portals-prepareprint          OK               2.72s   7 subtests passedsed
14/28 xdg-desktop-portal:portals / test-portals-print                 OK               2.59s   7 subtests passedsed
15/28 xdg-desktop-portal:portals / test-portals-savefile              OK               2.98s   7 subtests passedsed
16/28 xdg-desktop-portal:portals / test-portals-screenshot            OK               3.29s   6 subtests passedsed
17/28 xdg-desktop-portal:portals / test-portals-trash                 OK               1.83s   2 subtests passedsed
18/28 xdg-desktop-portal:portals / test-portals-wallpaper             OK               5.38s   6 subtests passedsed
19/28 xdg-desktop-portal:portals / limited-portals-openfile           OK               3.59s   15 subtests passedsed
20/28 xdg-desktop-portal:portals / limited-portals-savefile           OK               3.30s   7 subtests passedsed
21/28 xdg-desktop-portal / test-permission-store                      OK               2.07s   14 subtests passeded
22/28 xdg-desktop-portal / test-xdp-utils                             OK               0.10s   6 subtests passed
23/28 xdg-desktop-portal:pytest / pytest test_trash                   FAIL            25.06s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 MALLOC_PERTURB_=164 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/vjbdfb8y58mmnlv8wxf6hlacfz6zih03-python3.12-pytest-8.3.3/bin/pytest --verbose --log-level=DEBUG -k test_trash
 ✀  
============================= test session starts ==============================
platform linux -- Python 3.12.7, pytest-8.3.3, pluggy-1.5.0 -- /nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/bin/python3.12
cachedir: .pytest_cache
rootdir: /build/source/build
collecting ... collected 39 items / 37 deselected / 2 selected

tests/test_trash.py::TestTrash::test_version PASSED                      [ 50%]
tests/test_trash.py::TestTrash::test_trash_file ERROR                    [100%]

==================================== ERRORS ====================================
_________________ ERROR at setup of TestTrash.test_trash_file __________________

    @pytest.fixture()
    def session_bus() -> Iterator[SessionBusMock]:
        """
        Fixture to yield a DBusTestCase with a started session bus.
        """
        bus = SessionBusMock()
        bus.setUp()
        bus.start_session_bus()
>       con = bus.get_dbus(system_bus=False)

tests/conftest.py:32: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/vv992368yys0nr6mdlhqnd3ywkdbr2sm-python3.12-python-dbusmock-0.32.2/lib/python3.12/site-packages/dbusmock/testcase.py:372: in get_dbus
    return bustype.get_connection()
/nix/store/vv992368yys0nr6mdlhqnd3ywkdbr2sm-python3.12-python-dbusmock-0.32.2/lib/python3.12/site-packages/dbusmock/testcase.py:58: in get_connection
    return dbus.bus.BusConnection(val)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

cls = <class 'dbus.bus.BusConnection'>
address_or_type = 'unix:path=/build/dbusmock_data_lll03izr/session_bus.socket'
mainloop = None

    def __new__(cls, address_or_type=TYPE_SESSION, mainloop=None):
>       bus = cls._new_for_bus(address_or_type, mainloop=mainloop)
E       dbus.exceptions.DBusException: org.freedesktop.DBus.Error.NoServer: Failed to connect to socket /build/dbusmock_data_lll03izr/session_bus.socket: Connection refused

/nix/store/rvgwizx3949cq42yqh9ppj4rl1yq279z-python3.12-dbus-python-1.3.2/lib/python3.12/site-packages/dbus/bus.py:120: DBusException
=========================== short test summary info ============================
ERROR tests/test_trash.py::TestTrash::test_trash_file - dbus.exceptions.DBusE...
================== 1 passed, 37 deselected, 1 error in 4.42s ===================


24/28 xdg-desktop-portal:pytest / pytest test_clipboard               OK              36.58s20s
25/28 xdg-desktop-portal:pytest / pytest test_inputcapture            OK              43.08s20s
26/28 xdg-desktop-portal:pytest / pytest test_remotedesktop           OK              43.44s20s
27/28 xdg-desktop-portal:pytest / pytest test_email                   OK              44.10s20s
28/28 xdg-desktop-portal:pytest / pytest test_globalshortcuts         OK              44.91s20s

Summary of Failures:

23/28 xdg-desktop-portal:pytest / pytest test_trash           FAIL            25.06s   exit status 1

Ok:                 26  
Expected Fail:      0   
Fail:               1   
Unexpected Pass:    0   
Skipped:            1   
Timeout:            0   

Full log written to /build/source/build/meson-logs/testlog.txt
```
### Notify maintainers

@jtojnar

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.6, NixOS, 24.11 (Vicuna), 24.11.20241107.026f3ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ldzd19b4zgpzmaql8dc1kb4mf9bxq0il-source`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354510
