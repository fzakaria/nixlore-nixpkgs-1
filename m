From: "EliteAMDGamer" <EliteAMDGamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libportal-qt6-0.9.1
Date: Sat, 19 Apr 2025 04:42:56 +0000
Message-ID: <399951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399951
X-GitHub-Login: EliteAMDGamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Run sudo nixos-rebuild switch on a kde 6.3.4 system.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/294998061

### Relevant log output
```console
rror: builder for '/nix/store/jl6650q2iw06ffb9i82yyvbhl1zc9141-libportal-qt6-0.9.1.drv' failed with exit code 1;
last 25 log lines:
> [20/42] Compiling C object libportal/libportal.so.1.0.0.p/settings.c.o
> [21/42] Compiling C object libportal/libportal.so.1.0.0.p/spawn.c.o
> [22/42] Compiling C object libportal/libportal.so.1.0.0.p/print.c.o
> [23/42] Compiling C object libportal/libportal.so.1.0.0.p/updates.c.o
> [24/42] Compiling C object libportal/libportal.so.1.0.0.p/trash.c.o
> [25/42] Compiling C object libportal/libportal.so.1.0.0.p/portal.c.o
> [26/42] Compiling C object libportal/libportal.so.1.0.0.p/screenshot.c.o
> [27/42] Compiling C object libportal/libportal.so.1.0.0.p/wallpaper.c.o
> [28/42] Compiling C object libportal/libportal-qt6.so.1.0.0.p/meson-generated_.._portal-enums.c.o
> [29/42] Compiling C object tests/qt6/qt6-test.p/meson-generated_.._.._.._libportal_portal-enums.c.o
> [30/42] Compiling C object libportal/libportal.so.1.0.0.p/remote.c.o
> [31/42] Linking target libportal/libportal.so.1.0.0
> [32/42] Generating symbol file libportal/libportal.so.1.0.0.p/libportal.so.1.0.0.symbols
> [33/42] Compiling C++ object libportal/libportal-qt6.so.1.0.0.p/portal-qt6.cpp.o
> FAILED: libportal/libportal-qt6.so.1.0.0.p/portal-qt6.cpp.o
> g++ -Ilibportal/libportal-qt6.so.1.0.0.p -Ilibportal -I../libportal -I. -I.. -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/gio-unix-2.0 -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/mkspecs/linux-g++ -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/6.9.0 -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/6.9.0/QtCore -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtGui -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtGui/6.9.0 -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtGui/6.9.0/QtGui -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtWidgets -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtWidgets/6.9.0 -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtWidgets/6.9.0/QtWidgets -fvisibility=hidden -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -fPIC -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -std=c++17 -MD -MQ libportal/libportal-qt6.so.1.0.0.p/portal-qt6.cpp.o -MF libportal/libportal-qt6.so.1.0.0.p/portal-qt6.cpp.o.d -o libportal/libportal-qt6.so.1.0.0.p/portal-qt6.cpp.o -c ../libportal/portal-qt6.cpp
> ../libportal/portal-qt6.cpp:34:10: fatal error: private/qgenericunixservices_p.h: No such file or directory
>    34 | #include <private/qgenericunixservices_p.h>
>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> compilation terminated.
> [34/42] Compiling C++ object tests/qt6/qt6-test.p/meson-generated_moc_test.cpp.o
> [35/42] Generating libportal/Xdp-1.0.gir with a custom command (wrapped by meson to set env)
> ../libportal/glib-backports.h:80: Warning: Xdp: symbol='g_steal_handle_id': Skipping foreign symbolfrom namespace Gio
> [36/42] Compiling C++ object tests/qt6/qt6-test.p/test.cpp.o
> ninja: build stopped: subcommand failed.
For full logs, run:
nix log /nix/store/jl6650q2iw06ffb9i82yyvbhl1zc9141-libportal-qt6-0.9.1.drv
error: 1 dependencies of derivation '/nix/store/42s156g0dzzil0kbsc7vknjjjm5lld8q-libportal-qt6-0.9.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kb0v9wf66v2jc3ligyrwhkwk4rrw9knk-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/md0b6qvz5xvv0b2l8ipznvykf9jmdnhk-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f2x0ddrm2cfkwfwqp11hl7mmx159g910-nixos-system-nixos-25.05.20250417.b024ced.drv' failed to build
┏━ 1 Errors:
⋮
┃        > [32/42] Generating symbol file libportal/libportal.so.1.0.0.p/libportal.so.1.0.0.symbols
┃        > [33/42] Compiling C++ object libportal/libportal-qt6.so.1.0.0.p/portal-qt6.cpp.o
┃        > FAILED: libportal/libportal-qt6.so.1.0.0.p/portal-qt6.cpp.o
┃        > g++ -Ilibportal/libportal-qt6.so.1.0.0.p -Ilibportal -I../libportal -I. -I.. -I/nix/store/gdq1i8…
┃        > ../libportal/portal-qt6.cpp:34:10: fatal error: private/qgenericunixservices_p.h: No such file o…
┃        >    34 | #include <private/qgenericunixservices_p.h>
┃        >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
┃        > compilation terminated.
┃        > [34/42] Compiling C++ object tests/qt6/qt6-test.p/meson-generated_moc_test.cpp.o
┃        > [35/42] Generating libportal/Xdp-1.0.gir with a custom command (wrapped by meson to set env)
┃        > ../libportal/glib-backports.h:80: Warning: Xdp: symbol='g_steal_handle_id': Skipping foreign sym…
┃        > [36/42] Compiling C++ object tests/qt6/qt6-test.p/test.cpp.o
┃        > ninja: build stopped: subcommand failed.
┃        For full logs, run:
┃          nix log /nix/store/jl6650q2iw06ffb9i82yyvbhl1zc9141-libportal-qt6-0.9.1.drv
```
### Additional context

Just ran a update in the morning like always an the build failure was there.
```
Operating System: NixOS 25.05
KDE Plasma Version: 6.3.4
KDE Frameworks Version: 6.12.0
Qt Version: 6.8.2
Kernel Version: 6.14.2-cachyos (64-bit)
Graphics Platform: Wayland
```
### System metadata
```
- system: `"x86_64-linux"`
- host os: `Linux 6.14.2-cachyos, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.1`
- channels(root): `""`
- nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`
```
### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399951
