From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libportal-gtk: Broken on Darwin
Date: Tue, 27 May 2025 09:21:55 +0000
Message-ID: <411340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411340
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It is failing at at test in `libportal-gtk` in notifications for darwin machines.

### Steps to reproduce

1. Add `pomodoro-gtk` or add `libportal-gtk` to system packages or try to build via shell or build
2. Then run it.

### Expected behaviour

It should build pomodoro-gtk and libportal-gtk

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8y7ql30ayghy6k8yn7kc07p8vrq8ggvb-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1 --libdir=/nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/lib --libexecdir=/nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/libexec --bindir=/nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/bin --sbindir=/nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/sbin --includedir=/nix/store/pyplaaj90jj2d6ngry07lvmbm8xr6s8b-libportal-gtk4-0.9.1-dev/include --mandir=/nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/share/man --infodir=/nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/share/info --localedir=/nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dbackend-gtk3=disabled -Dbackend-gtk4=enabled -Dbackend-qt5=disabled -Dbackend-qt6=disabled -Dvapi=true -Dintrospection=true -Ddocs=true
The Meson build system
Version: 1.7.2
Source dir: /private/tmp/nix-build-libportal-gtk4-0.9.1.drv-0/source
Build dir: /private/tmp/nix-build-libportal-gtk4-0.9.1.drv-0/source/build
Build type: native build
Project name: libportal
Project version: 0.9.1
C compiler for the host machine: clang (clang 19.1.7 "clang version 19.1.7")
C linker for the host machine: clang ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Compiler for C supports arguments -Wno-unused-parameter: YES
Compiler for C supports arguments -Wno-missing-field-initializers: YES
Compiler for C supports arguments -fvisibility=hidden: YES
Has header "sys/vfs.h" : NO
Configuring config.h using configuration
Found pkg-config: YES (/nix/store/svafyjg9cly5zrq6hvbd34d14szvx2l7-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Build-time dependency glib-2.0 found: YES 2.84.1
Program /nix/store/hw65y64g076gs9kdnj0apw3694kgbmgv-glib-2.84.1-dev/bin/glib-mkenums found: YES (/nix/store/hw65y64g076gs9kdnj0apw3694kgbmgv-glib-2.84.1-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.84.1 (cached)
Program /nix/store/hw65y64g076gs9kdnj0apw3694kgbmgv-glib-2.84.1-dev/bin/glib-mkenums found: YES (/nix/store/hw65y64g076gs9kdnj0apw3694kgbmgv-glib-2.84.1-dev/bin/glib-mkenums)
Run-time dependency gio-2.0 found: YES 2.84.1
Run-time dependency gio-unix-2.0 found: YES 2.84.1
Run-time dependency gobject-introspection-1.0 found: YES 1.84.0
Dependency gobject-introspection-1.0 found: YES 1.84.0 (cached)
Program /nix/store/kjf5207miw1rdy2prskib37qq1vb1gmr-gobject-introspection-1.84.0-dev/bin/g-ir-scanner found: YES (/nix/store/kjf5207miw1rdy2prskib37qq1vb1gmr-gobject-introspection-1.84.0-dev/bin/g-ir-scanner)
Dependency gobject-introspection-1.0 found: YES 1.84.0 (cached)
Program /nix/store/kjf5207miw1rdy2prskib37qq1vb1gmr-gobject-introspection-1.84.0-dev/bin/g-ir-compiler found: YES (/nix/store/kjf5207miw1rdy2prskib37qq1vb1gmr-gobject-introspection-1.84.0-dev/bin/g-ir-compiler)
Program vapigen found: YES (/nix/store/159b608xcqvgr1lzgb4pjp2h3vspmrd7-vala-0.56.18/bin/vapigen)
Dependency gtk+-3.0 skipped: feature backend-gtk3 disabled
Run-time dependency gtk4 found: YES 4.18.5
Program vapigen found: YES (/nix/store/159b608xcqvgr1lzgb4pjp2h3vspmrd7-vala-0.56.18/bin/vapigen)
Compiler for language cpp skipped: feature backend-qt5 disabled
Dependency qt5 (modules: Core, Gui, X11Extras, Widgets) skipped: feature backend-qt5 disabled
Compiler for language cpp skipped: feature backend-qt6 disabled
Dependency qt6 (modules: Core, Gui, Widgets) skipped: feature backend-qt6 disabled
Program pytest-3 pytest found: NO
Program python3 (dbus, dbusmock) found: NO
Configuring libportal.toml using configuration
Build-time dependency gi-docgen found: YES 2025.3
Program gi-docgen found: YES (/nix/store/icx552m9wkyw7blwf2wi8bx9ibl30db8-gi-docgen-2025.3/bin/gi-docgen)
Build targets in project: 11

libportal 0.9.1

  Backends
    enabled backends: gtk4

  User defined options
    auto_features   : enabled
    backend-gtk3    : disabled
    backend-gtk4    : enabled
    backend-qt5     : disabled
    backend-qt6     : disabled
    bindir          : /nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/bin
    buildtype       : plain
    docs            : true
    includedir      : /nix/store/pyplaaj90jj2d6ngry07lvmbm8xr6s8b-libportal-gtk4-0.9.1-dev/include
    infodir         : /nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/share/info
    introspection   : true
    libdir          : /nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/lib
    libexecdir      : /nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/libexec
    localedir       : /nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/share/locale
    mandir          : /nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/share/man
    prefix          : /nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1
    sbindir         : /nix/store/mm6yc3xai7bf6kan6nxxq0hb43si3w8n-libportal-gtk4-0.9.1/sbin
    vapi            : true
    wrap_mode       : nodownload

Found ninja-1.12.1 at /nix/store/7xl5lynglh18jmk6s44q5win7n496yy4-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j10
[1/39] Generating GObject enum file libportal/portal-enums.h (wrapped by meson to capture output)
[2/39] Generating GObject enum file libportal/portal-enums.c (wrapped by meson to capture output)
[3/39] Compiling C object libportal/libportal.1.dylib.p/inputcapture-zone.c.o
[4/39] Compiling C object libportal/libportal.1.dylib.p/account.c.o
[5/39] Compiling C object libportal/libportal.1.dylib.p/camera.c.o
[6/39] Compiling C object libportal/libportal.1.dylib.p/email.c.o
[7/39] Compiling C object libportal/libportal.1.dylib.p/background.c.o
[8/39] Compiling C object libportal/libportal.1.dylib.p/dynamic-launcher.c.o
[9/39] Compiling C object libportal/libportal.1.dylib.p/filechooser.c.o
[10/39] Compiling C object libportal/libportal.1.dylib.p/inhibit.c.o
[11/39] Compiling C object libportal/libportal.1.dylib.p/inputcapture.c.o
[12/39] Compiling C object libportal/libportal.1.dylib.p/meson-generated_.._portal-enums.c.o
[13/39] Compiling C object libportal/libportal.1.dylib.p/parent.c.o
[14/39] Compiling C object libportal/libportal.1.dylib.p/portal.c.o
[15/39] Compiling C object libportal/libportal.1.dylib.p/location.c.o
[16/39] Compiling C object libportal/libportal.1.dylib.p/notification.c.o
FAILED: libportal/libportal.1.dylib.p/notification.c.o
clang -Ilibportal/libportal.1.dylib.p -Ilibportal -I../libportal -I. -I.. -I/nix/store/hw65y64g076gs9kdnj0apw3694kgbmgv-glib-2.84.1-dev/include -I/nix/store/hw65y64g076gs9kdnj0apw3694kgbmgv-glib-2.84.1-dev/include/glib-2.0 -I/nix/store/4wmrqz99lp2cd5wr2062rskx3iwlabgv-glib-2.84.1/lib/glib-2.0/include -I/nix/store/hw65y64g076gs9kdnj0apw3694kgbmgv-glib-2.84.1-dev/include/gio-unix-2.0 -fvisibility=hidden -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -MD -MQ libportal/libportal.1.dylib.p/notification.c.o -MF libportal/libportal.1.dylib.p/notification.c.o.d -o libportal/libportal.1.dylib.p/notification.c.o -c ../libportal/notification.c
../libportal/notification.c:85:8: error: call to undeclared function 'memfd_create'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   85 |   fd = memfd_create (name, MFD_ALLOW_SEALING);
      |        ^
../libportal/notification.c:85:28: error: use of undeclared identifier 'MFD_ALLOW_SEALING'
   85 |   fd = memfd_create (name, MFD_ALLOW_SEALING);
      |                            ^
../libportal/notification.c:331:16: error: call to undeclared function 'memfd_create'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  331 |           fd = memfd_create ("notification-media", MFD_ALLOW_SEALING);
      |                ^
../libportal/notification.c:331:52: error: use of undeclared identifier 'MFD_ALLOW_SEALING'
  331 |           fd = memfd_create ("notification-media", MFD_ALLOW_SEALING);
      |                                                    ^
4 errors generated.
[17/39] Compiling C object libportal/libportal.1.dylib.p/openuri.c.o
[18/39] Compiling C object libportal/libportal.1.dylib.p/inputcapture-pointerbarrier.c.o
[19/39] Compiling C object libportal/libportal.1.dylib.p/print.c.o
[20/39] Compiling C object libportal/libportal.1.dylib.p/screenshot.c.o
[21/39] Compiling C object libportal/libportal.1.dylib.p/session.c.o
[22/39] Compiling C object libportal/libportal.1.dylib.p/remote.c.o
[23/39] Compiling C object libportal/libportal.1.dylib.p/trash.c.o
[24/39] Compiling C object libportal/libportal.1.dylib.p/settings.c.o
[25/39] Compiling C object libportal/libportal.1.dylib.p/spawn.c.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/zxdp3r7mnikb6mjs8d8fl92d25j6p6c4-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

CC @jtojnar and pomodoro-gtk @Aleksanaa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411340
