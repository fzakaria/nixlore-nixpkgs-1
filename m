From: "eragon4rya" <eragon4rya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qemu-xen
Date: Wed, 07 May 2025 01:32:56 +0000
Message-ID: <404804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404804
X-GitHub-Login: eragon4rya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

not sure
ignore following hydra status I didnt check, feel free to check yourself
rel #399794

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/0nbf7ywjwaf63n0pprz857plsakwaw3m-qemu-xen-9.2.3.drv' failed with exit code 1;
       last 25 log lines:
       > In file included from /build/qemu-9.2.3/include/ui/sdl2.h:16,
       >                  from ../ui/sdl2-gl.c:31:
       > /nix/store/3r1cplqpqfxc3j3my2ma0l311rs932qy-sdl2-compat-2.32.54-dev/include/SDL2/SDL_syswm.h:68:10: fatal error: X11/Xlib.h: No such file or directory
       >    68 | #include <X11/Xlib.h>
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       > [2100/2877] Compiling C object libcommon.a.p/ui_sdl2-2d.c.o
       > FAILED: libcommon.a.p/ui_sdl2-2d.c.o
       > gcc -m64 -Ilibcommon.a.p -Isubprojects/libvduse -I../subprojects/libvduse -I/nix/store/agjd1v9yzmby3s2nx8z39anbp6b5j6qz-capstone-5.0.6/include/capstone -I/nix/store/5k4vicckqjyrlywv1jnq63x5gb6frfwi-gnutls-3.8.9-dev/include -I/nix/store/dkljk9vsk9yf5r8x53ph3yfppag8ix56-pixman-0.44.2/include/pixman-1 -I/nix/store/vlzlx6gi0cq3r2862cqarv616wv0n596-libpng-apng-1.6.46-dev/include/libpng16 -I/nix/store/iinalnnysn3xia10qx0hg37hgjn3mjby-spice-protocol-0.14.4/include/spice-1 -I/nix/store/mzcbw3mna63rg429bbmajh7kb9my1ahw-spice-0.15.2/include/spice-server -I/nix/store/hn19nyhqdx3hnix88yri8vap30pqs8x3-zlib-1.3.1-dev/include -I/nix/store/4jz40sq974dwrbk7ppg78pm10p9viivl-libjpeg-turbo-3.0.4-dev/include -I/nix/store/b4pwhgccbw7rb0wp25c47f6qfd04yg1f-libepoxy-1.5.10-dev/include -I/nix/store/82ffxxqq1zarn0w7001vmd3pyhvx12xf-systemd-minimal-libs-257.5-dev/include -I/nix/store/kjrrafa318qpy5xizg4p4318f5gr2nxx-canokey-qemu-0-unstable-2023-06-06-dev/include -I/nix/store/xnl5jyb3g1qndds5xff8037qmrgbsnmi-libusb-1.0.28-dev/include/libusb-1.0 -I/nix/store/38kmca3k5fqh0sla6ycvn2d8qb58ij3g-xen-4.19.1-dev/include -I/nix/store/3r1cplqpqfxc3j3my2ma0l311rs932qy-sdl2-compat-2.32.54-dev/include -I/nix/store/3r1cplqpqfxc3j3my2ma0l311rs932qy-sdl2-compat-2.32.54-dev/include/SDL2 -I/nix/store/0bbzax4w2bdkn96a6wwa5xwfhiwh4lhy-libseccomp-2.6.0-dev/include -I/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/include -I/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/ysm6ybv02ms2v6lzsx7fnqi2cy937l9x-glib-2.82.5/lib/glib-2.0/include -I/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/include/gio-unix-2.0 -I/nix/store/ykaks92z5nq0hyjnlia7pydgnkky92hx-zstd-1.5.7-dev/include -I/nix/store/gim4ww0196hr4k7rp43k89mmnnsahr97-libslirp-4.9.0/include/slirp -I/nix/store/5z8g4p7m2xfkwv8a0zvlsn1sf0lgs2f7-ncurses-6.5-dev/include -I/nix/store/s9ycdjd8fyw55sdsd6hsjv7ivzc618w2-mesa-libgbm-25.0.1/include -I/nix/store/3jyhgyym6wvp5wgznmrz4vvm0fhps6jz-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nhqm83a98qbdfd45blsnw8jwr4byiay9-virglrenderer-1.1.1/include/virgl -I/nix/store/bzs8szg7b7qdxd6879qwv7bjcai91jyg-libcacard-2.8.1/include/cacard -I/nix/store/f8llfnqrsxz9v7vcysdy5fprwph1wfhn-usbredir-0.15.0-dev/include -I/nix/store/4zw5a4j58p3ysi12pwkr4k1yy6pfbkc1-alsa-lib-1.2.13-dev/include -I/nix/store/sfy7lk9b1g0x5xlx6aj76dn0y7pdc1pq-libpulseaudio-17.0-dev/include -I/nix/store/05f87y5y7yz0z2rs50fnr8hcgvb14v36-libjack2-1.9.22-dev/include -I/nix/store/6g8bhlvsql801mk2w8zzj3qmqdkxmjnc-pipewire-1.4.2-dev/include/pipewire-0.3 -I/nix/store/6g8bhlvsql801mk2w8zzj3qmqdkxmjnc-pipewire-1.4.2-dev/include/spa-0.2 -I/nix/store/nrds90ayrp3vngqdbg3nkbc662k63g6a-libiscsi-1.20.0/include -I/nix/store/ikq4wgha3hszzqfwrjprnypfzzixk2bn-liburing-2.9-dev/include -I/nix/store/4m8ys00i0vsj756l5ldsz5hyv993rrvh-curl-8.12.1-dev/include -fdiagnostics-color=auto -Wall -Winvalid-pch -std=gnu11 -O2 -g -fstack-protector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-fallthrough=2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes -Wnested-externs -Wold-style-declaration -Wold-style-definition -Wredundant-decls -Wshadow=local -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Wwrite-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value -isystem /build/qemu-9.2.3/linux-headers -isystem linux-headers -iquote . -iquote /build/qemu-9.2.3 -iquote /build/qemu-9.2.3/include -iquote /build/qemu-9.2.3/host/include/x86_64 -iquote /build/qemu-9.2.3/host/include/generic -iquote /build/qemu-9.2.3/tcg/i386 -pthread -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=zero -fzero-call-used-regs=used-gpr -fPIE -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -DNCURSES_WIDECHAR=1 -D_GNU_SOURCE=1 -D_REENTRANT -Wno-undef -MD -MQ libcommon.a.p/ui_sdl2-2d.c.o -MF libcommon.a.p/ui_sdl2-2d.c.o.d -o libcommon.a.p/ui_sdl2-2d.c.o -c ../ui/sdl2-2d.c
       > In file included from /build/qemu-9.2.3/include/ui/sdl2.h:16,
       >                  from ../ui/sdl2-2d.c:29:
       > /nix/store/3r1cplqpqfxc3j3my2ma0l311rs932qy-sdl2-compat-2.32.54-dev/include/SDL2/SDL_syswm.h:68:10: fatal error: X11/Xlib.h: No such file or directory
       >    68 | #include <X11/Xlib.h>
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       > [2101/2877] Compiling C object libcommon.a.p/ui_sdl2-input.c.o
       > FAILED: libcommon.a.p/ui_sdl2-input.c.o
       > gcc -m64 -Ilibcommon.a.p -Isubprojects/libvduse -I../subprojects/libvduse -I/nix/store/agjd1v9yzmby3s2nx8z39anbp6b5j6qz-capstone-5.0.6/include/capstone -I/nix/store/5k4vicckqjyrlywv1jnq63x5gb6frfwi-gnutls-3.8.9-dev/include -I/nix/store/dkljk9vsk9yf5r8x53ph3yfppag8ix56-pixman-0.44.2/include/pixman-1 -I/nix/store/vlzlx6gi0cq3r2862cqarv616wv0n596-libpng-apng-1.6.46-dev/include/libpng16 -I/nix/store/iinalnnysn3xia10qx0hg37hgjn3mjby-spice-protocol-0.14.4/include/spice-1 -I/nix/store/mzcbw3mna63rg429bbmajh7kb9my1ahw-spice-0.15.2/include/spice-server -I/nix/store/hn19nyhqdx3hnix88yri8vap30pqs8x3-zlib-1.3.1-dev/include -I/nix/store/4jz40sq974dwrbk7ppg78pm10p9viivl-libjpeg-turbo-3.0.4-dev/include -I/nix/store/b4pwhgccbw7rb0wp25c47f6qfd04yg1f-libepoxy-1.5.10-dev/include -I/nix/store/82ffxxqq1zarn0w7001vmd3pyhvx12xf-systemd-minimal-libs-257.5-dev/include -I/nix/store/kjrrafa318qpy5xizg4p4318f5gr2nxx-canokey-qemu-0-unstable-2023-06-06-dev/include -I/nix/store/xnl5jyb3g1qndds5xff8037qmrgbsnmi-libusb-1.0.28-dev/include/libusb-1.0 -I/nix/store/38kmca3k5fqh0sla6ycvn2d8qb58ij3g-xen-4.19.1-dev/include -I/nix/store/3r1cplqpqfxc3j3my2ma0l311rs932qy-sdl2-compat-2.32.54-dev/include -I/nix/store/3r1cplqpqfxc3j3my2ma0l311rs932qy-sdl2-compat-2.32.54-dev/include/SDL2 -I/nix/store/0bbzax4w2bdkn96a6wwa5xwfhiwh4lhy-libseccomp-2.6.0-dev/include -I/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/include -I/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/ysm6ybv02ms2v6lzsx7fnqi2cy937l9x-glib-2.82.5/lib/glib-2.0/include -I/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/include/gio-unix-2.0 -I/nix/store/ykaks92z5nq0hyjnlia7pydgnkky92hx-zstd-1.5.7-dev/include -I/nix/store/gim4ww0196hr4k7rp43k89mmnnsahr97-libslirp-4.9.0/include/slirp -I/nix/store/5z8g4p7m2xfkwv8a0zvlsn1sf0lgs2f7-ncurses-6.5-dev/include -I/nix/store/s9ycdjd8fyw55sdsd6hsjv7ivzc618w2-mesa-libgbm-25.0.1/include -I/nix/store/3jyhgyym6wvp5wgznmrz4vvm0fhps6jz-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nhqm83a98qbdfd45blsnw8jwr4byiay9-virglrenderer-1.1.1/include/virgl -I/nix/store/bzs8szg7b7qdxd6879qwv7bjcai91jyg-libcacard-2.8.1/include/cacard -I/nix/store/f8llfnqrsxz9v7vcysdy5fprwph1wfhn-usbredir-0.15.0-dev/include -I/nix/store/4zw5a4j58p3ysi12pwkr4k1yy6pfbkc1-alsa-lib-1.2.13-dev/include -I/nix/store/sfy7lk9b1g0x5xlx6aj76dn0y7pdc1pq-libpulseaudio-17.0-dev/include -I/nix/store/05f87y5y7yz0z2rs50fnr8hcgvb14v36-libjack2-1.9.22-dev/include -I/nix/store/6g8bhlvsql801mk2w8zzj3qmqdkxmjnc-pipewire-1.4.2-dev/include/pipewire-0.3 -I/nix/store/6g8bhlvsql801mk2w8zzj3qmqdkxmjnc-pipewire-1.4.2-dev/include/spa-0.2 -I/nix/store/nrds90ayrp3vngqdbg3nkbc662k63g6a-libiscsi-1.20.0/include -I/nix/store/ikq4wgha3hszzqfwrjprnypfzzixk2bn-liburing-2.9-dev/include -I/nix/store/4m8ys00i0vsj756l5ldsz5hyv993rrvh-curl-8.12.1-dev/include -fdiagnostics-color=auto -Wall -Winvalid-pch -std=gnu11 -O2 -g -fstack-protector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-fallthrough=2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes -Wnested-externs -Wold-style-declaration -Wold-style-definition -Wredundant-decls -Wshadow=local -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Wwrite-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value -isystem /build/qemu-9.2.3/linux-headers -isystem linux-headers -iquote . -iquote /build/qemu-9.2.3 -iquote /build/qemu-9.2.3/include -iquote /build/qemu-9.2.3/host/include/x86_64 -iquote /build/qemu-9.2.3/host/include/generic -iquote /build/qemu-9.2.3/tcg/i386 -pthread -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=zero -fzero-call-used-regs=used-gpr -fPIE -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -DNCURSES_WIDECHAR=1 -D_GNU_SOURCE=1 -D_REENTRANT -Wno-undef -MD -MQ libcommon.a.p/ui_sdl2-input.c.o -MF libcommon.a.p/ui_sdl2-input.c.o.d -o libcommon.a.p/ui_sdl2-input.c.o -c ../ui/sdl2-input.c
       > In file included from /build/qemu-9.2.3/include/ui/sdl2.h:16,
       >                  from ../ui/sdl2-input.c:29:
       > /nix/store/3r1cplqpqfxc3j3my2ma0l311rs932qy-sdl2-compat-2.32.54-dev/include/SDL2/SDL_syswm.h:68:10: fatal error: X11/Xlib.h: No such file or directory
       >    68 | #include <X11/Xlib.h>
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/0nbf7ywjwaf63n0pprz857plsakwaw3m-qemu-xen-9.2.3.drv
error: 1 dependencies of derivation '/nix/store/1rjh60r3jl3mm1abg3dk4prk8px04m5v-etc-default-xencommons.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x164cfczr4lb6sh5g7qjxbp35fmhp4bi-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b4cvd1x08xcah0v3m8dqpmp3cq4nn9j6-unit-xen-qemu-dom0-disk-backend.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m1ingiigxljjvdgbshxsq5g72q3k7gyq-unit-xendomains.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s7manw8ww3mdz2l5khllrn2h64wrw7yx-nixos-system-hippo-25.05.20250505.3730d8a.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250503.7a2622e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404804
