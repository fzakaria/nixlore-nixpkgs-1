From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prusa Slicer won't open, segmentation fault errors
Date: Thu, 18 Jul 2024 17:41:11 +0000
Message-ID: <328235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328235
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Prusa Slicer no longer opens, it errors out with "segmentation fault" in the terminal and in `journalctl`, it shows the error in the snapshot below.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Prusa Slicer from terminal
2. Error occurs immediately

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
Error
```
Jul 18 10:37:49 ryzennova systemd-coredump[276869]: [🡕] Process 276867 (.prusa-slicer-w) of user 1000 dumped core.

                                                    Module libdatrie.so.1 without build-id.
                                                    Module libxml2.so.2 without build-id.
                                                    Module libjson-glib-1.0.so.0 without build-id.
                                                    Module libsharpyuv.so.0 without build-id.
                                                    Module libbrotlicommon.so.1 without build-id.
                                                    Module libkeyutils.so.1 without build-id.
                                                    Module libkrb5support.so.0 without build-id.
                                                    Module libcom_err.so.3 without build-id.
                                                    Module libk5crypto.so.3 without build-id.
                                                    Module libkrb5.so.3 without build-id.
                                                    Module libunistring.so.5 without build-id.
                                                    Module libXdmcp.so.6 without build-id.
                                                    Module libXau.so.6 without build-id.
                                                    Module liblz4.so.1 without build-id.
                                                    Module libcap.so.2 without build-id.
                                                    Module libpcre2-8.so.0 without build-id.
                                                    Module libselinux.so.1 without build-id.
                                                    Module libxcb-shm.so.0 without build-id.
                                                    Module libxcb-render.so.0 without build-id.
                                                    Module libXrender.so.1 without build-id.
                                                    Module libgraphite2.so.3 without build-id.
                                                    Module libthai.so.0 without build-id.
                                                    Module libXinerama.so.1 without build-id.
                                                    Module libXrandr.so.2 without build-id.
                                                    Module libXcomposite.so.1 without build-id.
                                                    Module libXdamage.so.1 without build-id.
                                                    Module libXcursor.so.1 without build-id.
                                                    Module libxkbcommon.so.0 without build-id.
                                                    Module libXfixes.so.3 without build-id.
                                                    Module libtracker-sparql-3.0.so.0 without build-id.
                                                    Module libXi.so.6 without build-id.
                                                    Module libepoxy.so.0 without build-id.
                                                    Module libfribidi.so.0 without build-id.
                                                    Module libffi.so.8 without build-id.
                                                    Module libdeflate.so.0 without build-id.
                                                    Module libLerc.so.4 without build-id.
                                                    Module libwebp.so.7 without build-id.
                                                    Module libfreetype.so.6 without build-id.
                                                    Module libpangoft2-1.0.so.0 without build-id.
                                                    Module libXtst.so.6 without build-id.
                                                    Module libXxf86vm.so.1 without build-id.
                                                    Module libpcre2-32.so.0 without build-id.
                                                    Module libbrotlidec.so.1 without build-id.
                                                    Module libgssapi_krb5.so.2 without build-id.
                                                    Module libpsl.so.5 without build-id.
                                                    Module libssh2.so.1 without build-id.
                                                    Module libidn2.so.0 without build-id.
                                                    Module libnghttp2.so.14 without build-id.
                                                    Module libxcb.so.1 without build-id.
                                                    Module libOpenGL.so.0 without build-id.
                                                    Module libGLdispatch.so.0 without build-id.
                                                    Module libGLX.so.0 without build-id.
                                                    Module libzstd.so.1 without build-id.
                                                    Module liblzma.so.5 without build-id.
                                                    Module libbz2.so.1 without build-id.
                                                    Module libblosc.so.1 without build-id.
                                                    Module libicuuc.so.74 without build-id.
                                                    Module libicui18n.so.74 without build-id.
                                                    Module libicudata.so.74 without build-id.
                                                    Module libgcc_s.so.1 without build-id.
                                                    Module libfontconfig.so.1 without build-id.
                                                    Module libharfbuzz.so.0 without build-id.
                                                    Module libpango-1.0.so.0 without build-id.
                                                    Module libpangocairo-1.0.so.0 without build-id.
                                                    Module libEGL.so.1 without build-id.
                                                    Module libtiff.so.6 without build-id.
                                                    Module libwx_gtk3u_gl-3.2.so.0 without build-id.
                                                    Module libwx_gtk3u_html-3.2.so.0 without build-id.
                                                    Module libwx_gtk3u_core-3.2.so.0 without build-id.
                                                    Module libwx_baseu-3.2.so.0 without build-id.
                                                    Module libz.so.1 without build-id.
                                                    Module libXext.so.6 without build-id.
                                                    Module libX11.so.6 without build-id.
                                                    Module libICE.so.6 without build-id.
                                                    Module libSM.so.6 without build-id.
                                                    Module libGLU.so.1 without build-id.
                                                    Module libGL.so.1 without build-id.
                                                    Module libGLEW.so.2.2 without build-id.
                                                    Module libexpat.so.1 without build-id.
                                                    Module libnlopt.so.0 without build-id.
                                                    Module libtbbmalloc.so.2 without build-id.
                                                    Module libtbb.so.12 without build-id.
                                                    Module libHalf-2_5.so.25 without build-id.
                                                    Module libboost_iostreams.so.1.81.0 without build-id.
                                                    Module libboost_system.so.1.81.0 without build-id.
                                                    Module libopenvdb.so.11.0 without build-id.
                                                    Module libjpeg.so.62 without build-id.
                                                    Module libpng16.so.16 without build-id.
                                                    Module libgmp.so.10 without build-id.
                                                    Module libmpfr.so.6 without build-id.
                                                    Module libgmpxx.so.4 without build-id.
                                                    Module libqhull_r.so.8.0 without build-id.
                                                    Module libboost_date_time.so.1.81.0 without build-id.
                                                    Module libboost_atomic.so.1.81.0 without build-id.
                                                    Module libboost_chrono.so.1.81.0 without build-id.
                                                    Module libboost_regex.so.1.81.0 without build-id.
                                                    Module libboost_thread.so.1.81.0 without build-id.
                                                    Module libboost_locale.so.1.81.0 without build-id.
                                                    Module libboost_filesystem.so.1.81.0 without build-id.
                                                    Module libboost_log.so.1.81.0 without build-id.
                                                    Module libstdc++.so.6 without build-id.
                                                    Stack trace of thread 276867:
                                                    #0  0x0000000000000000 n/a (n/a + 0x0)
                                                    ELF object binary architecture: AMD x86-64
```
### Additional context
System Specs:
```
Operating System: NixOS 24.11
KDE Plasma Version: 6.1.2
KDE Frameworks Version: 6.4.0
Qt Version: 6.7.2
Kernel Version: 6.9.9-xanmod1 (64-bit)
Graphics Platform: Wayland
Processors: 12 × AMD Ryzen 5 5600G with Radeon Graphics
Memory: 27.3 GiB of RAM
Graphics Processor: NVIDIA GeForce RTX 2060/PCIe/SSE2
Manufacturer: Micro-Star International Co., Ltd.
Product Name: MS-7C56
System Version: 1.0
```
### Notify maintainers
@moredread @tweber @tmarkus

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240716.f4fd4b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.3`
 - nixpkgs: `/nix/store/bc1y69xcycksa4bvvdps2adcbn398802-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328235
