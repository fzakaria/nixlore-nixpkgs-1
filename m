From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.38.0 -> 0.39.0
Date: Mon, 30 Sep 2024 08:12:09 +0000
Message-ID: <344452.c2382409984@nixpkgs.nixlore.dev>
In-Reply-To: <344452@nixpkgs.nixlore.dev>
References: <344452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344452#issuecomment-2382409984
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update seems to have broken `mpv` on `darwin` it failed for me on both `x86_64-darwin` and  `aarch64-darwin`

<pre>
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/27wvqx4ir0q20k1zgrhsdxl0d9xqwnj8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS /private/tmp/nix-build-mpv-0.39.0.drv-0/source
patching script interpreter paths in docutils-wrapper.py dylib_unhell.py file2string.py gen-interface-changes.py gen-mpv-desktop.py macos-sdk-version.py macos-swift-lib-directory.py matroska.py osxbundle.py stats-conv.py gen-osd-font.sh idet.sh
docutils-wrapper.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
dylib_unhell.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
file2string.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
gen-interface-changes.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
gen-mpv-desktop.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
macos-sdk-version.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
macos-swift-lib-directory.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
matroska.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
osxbundle.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
stats-conv.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3"
gen-osd-font.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iafzjk7zbkqaszqfp6n006vvxjrpn4f6-bash-5.2p32/bin/sh"
idet.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iafzjk7zbkqaszqfp6n006vvxjrpn4f6-bash-5.2p32/bin/sh"
/private/tmp/nix-build-mpv-0.39.0.drv-0/source
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0 --libdir=/nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/lib --libexecdir=/nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/libexec --bindir=/nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/bin --sbindir=/nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/sbin --includedir=/nix/store/fsz00ybfxyb7zl9r1bhcf9cgxjcwj3i8-mpv-0.39.0-dev/include --mandir=/nix/store/a004hb779xvgvsk6h2ylqm7b2g60spmx-mpv-0.39.0-man/share/man --infodir=/nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/share/info --localedir=/nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/share/locale -Dauto_features=auto -Dwrap_mode=nodownload --buildtype=plain -Ddefault_library=shared -Dlibmpv=true -Dlibarchive=enabled -Dmanpage-build=enabled -Dcdda=disabled -Ddvbin=disabled -Ddvdnav=disabled -Dopenal=enabled -Dsdl2=disabled -Dswift-build=enabled -Dmacos-cocoa-cb=enabled -Dvideotoolbox-pl=disabled
[1mThe Meson build system[0m
Version: 1.5.1
Source dir: [1m/private/tmp/nix-build-mpv-0.39.0.drv-0/source[0m
Build dir: [1m/private/tmp/nix-build-mpv-0.39.0.drv-0/source/build[0m
Build type: [1mnative build[0m
Project name: [1mmpv[0m
Project version: [1m0.39.0[0m
C compiler for the host machine: [1mclang[0m (clang 15.0.7 "clang version 15.0.7")
C linker for the host machine: [1mclang[0m ld64 951.9
Host machine cpu family: [1maarch64[0m
Host machine cpu: [1maarch64[0m
Program [1mpython3[0m found: [1;32mYES[0m (/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/bin/python3)
Found pkg-config: [1;32mYES[0m [1m(/nix/store/g694qc6kxcl6p74n18aq81ry1wvzxfm3-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mlibavcodec[0m found: [1;32mYES[0m [36m60.31.102[0m
Run-time dependency [1mlibavfilter[0m found: [1;32mYES[0m [36m9.12.100[0m
Run-time dependency [1mlibavformat[0m found: [1;32mYES[0m [36m60.16.100[0m
Run-time dependency [1mlibavutil[0m found: [1;32mYES[0m [36m58.29.100[0m
Run-time dependency [1mlibswresample[0m found: [1;32mYES[0m [36m4.12.100[0m
Run-time dependency [1mlibswscale[0m found: [1;32mYES[0m [36m7.5.100[0m
Run-time dependency [1mlibplacebo[0m found: [1;32mYES[0m [36m7.349.0[0m
Run-time dependency [1mlibass[0m found: [1;32mYES[0m [36m0.17.3[0m
Compiler for C supports arguments -Wdisabled-optimization: [1;32mYES[0m
Compiler for C supports arguments -Wempty-body: [1;32mYES[0m
Compiler for C supports arguments -Wformat: [1;32mYES[0m
Compiler for C supports arguments -Wimplicit-fallthrough: [1;32mYES[0m
Compiler for C supports arguments -Wparentheses: [1;32mYES[0m
Compiler for C supports arguments -Wpointer-arith: [1;32mYES[0m
Compiler for C supports arguments -Wshadow: [1;32mYES[0m
Compiler for C supports arguments -Wundef: [1;32mYES[0m
Compiler for C supports arguments -Wvla: [1;32mYES[0m
Compiler for C supports arguments -Wno-cast-function-type: [1;32mYES[0m
Compiler for C supports arguments -Wno-format-zero-length: [1;32mYES[0m
Compiler for C supports arguments -Wno-missing-field-initializers: [1;32mYES[0m
Compiler for C supports arguments -Wno-sign-compare: [1;32mYES[0m
Compiler for C supports arguments -Wno-switch: [1;32mYES[0m
Compiler for C supports arguments -Wno-unused-parameter: [1;32mYES[0m
Compiler for C supports arguments -fno-math-errno: [1;32mYES[0m
Compiler for C supports arguments -fno-signed-zeros: [1;32mYES[0m
Compiler for C supports arguments -fno-trapping-math: [1;32mYES[0m
Compiler for C supports arguments -Wmissing-prototypes: [1;32mYES[0m
Compiler for C supports arguments -Wstrict-prototypes: [1;32mYES[0m
Compiler for C supports arguments -Werror=implicit-function-declaration: [1;32mYES[0m
Compiler for C supports arguments -Wno-pointer-sign: [1;32mYES[0m
Compiler for C supports arguments -Wformat -Werror=format-security: [1;32mYES[0m
Compiler for C supports link arguments -Wl,-z,noexecstack: [1;31mNO[0m
Compiler for C supports link arguments -Wl,--nxcompat,--no-seh,--dynamicbase: [1;31mNO[0m
Run-time dependency [1mdl[0m found: [1;32mYES[0m
Library [1matomic[0m found: [1;31mNO[0m
Compiler for C supports link arguments -rdynamic: [1;32mYES[0m
Run-time dependency [1mthreads[0m found: [1;32mYES[0m
Header "[1mpthread.h[0m" has symbol "[1mpthread_condattr_setclock[0m" with dependency threads: [1;31mNO[0m
Run-time dependency [1mappleframeworks[0m found: [1;32mYES[0m (Cocoa, IOKit, QuartzCore)
Checking for function "[1mfork[0m" : [1;32mYES[0m
Checking for function "[1mppoll[0m" : [1;31mNO[0m
Checking for function "[1mmemrchr[0m" : [1;31mNO[0m
Library [1mwindowsapp[0m skipped: feature [1muwp[0m disabled
Checking for function "[1mglob[0m" : [1;32mYES[0m
Header "[1msys/vt.h[0m" has symbol "[1mVT_GETMODE[0m" : [1;31mNO[0m
Header "[1msys/consio.h[0m" has symbol "[1mVT_GETMODE[0m" : [1;31mNO[0m
Header "[1mdev/wscons/wsdisplay_usl_io.h[0m" has symbol "[1mVT_GETMODE[0m" : [1;31mNO[0m
Checking for function "[1mfstatfs[0m" : [1;32mYES[0m
Checking for function "[1mfstatfs[0m" : [1;31mNO[0m
Checking if "[1mvector check[0m" compiles: [1;32mYES[0m
Program [1m/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/docutils-wrapper.py[0m found: [1;32mYES[0m (/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/docutils-wrapper.py)
Program [1m/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/file2string.py[0m found: [1;32mYES[0m (/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/file2string.py)
Program [1m/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/matroska.py[0m found: [1;32mYES[0m (/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/matroska.py)
Program [1m/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/gen-mpv-desktop.py[0m found: [1;32mYES[0m (/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/gen-mpv-desktop.py)
Dependency [1mlibcdio[0m skipped: feature [1mcdda[0m disabled
Dependency [1mlibcdio_paranoia[0m skipped: feature [1mcdda[0m disabled
Has header "[1mlinux/dvb/frontend.h[0m" skipped: feature [1mdvbin[0m disabled
Dependency [1mdvdnav[0m skipped: feature [1mdvdnav[0m disabled
Dependency [1mdvdread[0m skipped: feature [1mdvdnav[0m disabled
Run-time dependency [1miconv[0m found: [1;32mYES[0m
Run-time dependency [1mmujs[0m found: [1;32mYES[0m [36m1.3.5[0m
Run-time dependency [1mlcms2[0m found: [1;32mYES[0m [36m2.16[0m
Run-time dependency [1mlibarchive[0m found: [1;32mYES[0m [36m3.7.4[0m
Run-time dependency [1mlibavdevice[0m found: [1;32mYES[0m [36m60.3.100[0m
Run-time dependency [1mlibbluray[0m found: [1;32mYES[0m [36m1.3.4[0m
Library [1mm[0m found: [1;32mYES[0m
Library [1mrt[0m found: [1;31mNO[0m
Run-time dependency [1mlua[0m found: [1;32mYES[0m [36m5.2.4[0m
Run-time dependency [1mrubberband[0m found: [1;32mYES[0m [36m3.3.0[0m
Dependency [1msdl2[0m skipped: feature [1msdl2[0m disabled
Run-time dependency [1muchardet[0m found: [1;32mYES[0m [36m0.0.8[0m
Did not find CMake 'cmake'
Found CMake: [1;31mNO[0m
Run-time dependency [1mvapoursynth[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mvapoursynth-script[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mzimg[0m found: [1;32mYES[0m [36m3.0.5[0m
Run-time dependency [1mzlib[0m found: [1;32mYES[0m [36m1.3.1[0m
Run-time dependency [1malsa[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mappleframeworks[0m found: [1;32mYES[0m (Foundation, AudioToolbox)
Header "[1mAudioToolbox/AudioToolbox.h[0m" has symbol "[1mkAudioUnitSubType_RemoteIO[0m" : [1;31mNO[0m
Run-time dependency [1mappleframeworks[0m found: [1;32mYES[0m (CoreMedia, AVFoundation)
Run-time dependency [1mappleframeworks[0m found: [1;32mYES[0m (CoreFoundation, CoreAudio, AudioUnit, AudioToolbox)
Run-time dependency [1mjack[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mopenal[0m found: [1;32mYES[0m [36m1.23.1[0m
Library [1mOpenSLES[0m found: [1;31mNO[0m
Header "[1msys/soundcard.h[0m" has symbol "[1mSNDCTL_DSP_HALT[0m" : [1;31mNO[0m
Run-time dependency [1mlibpipewire-0.3[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mlibpulse[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1msndio[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Header "[1maudioclient.h[0m" has symbol "[1mIAudioClient[0m" skipped: feature [1mwasapi[0m disabled
Run-time dependency [1mcaca[0m found: [1;32mYES[0m [36m0.99.beta20[0m
Has header "[1md3d9.h[0m" skipped: feature [1mdirect3d[0m disabled
Run-time dependency [1mlibdrm[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Dependency [1mgbm[0m skipped: feature [1mgbm[0m disabled
Run-time dependency [1mlibjpeg[0m found: [1;32mYES[0m [36m3.0.3[0m
Dependency [1mshaderc[0m skipped: feature [1mshaderc[0m disabled
Run-time dependency [1mlibsixel[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Checking for function "[1mshm_open[0m" : [1;32mYES[0m
Dependency [1mspirv-cross-c-shared[0m skipped: feature [1mspirv-cross[0m disabled
Run-time dependency [1mwayland-client[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mwayland-cursor[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mwayland-protocols[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mxkbcommon[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mwayland-client[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Has header "[1mlinux/input-event-codes.h[0m" with dependency wayland-client: [1;31mNO[0m
Program [1mwayland-scanner[0m found: [1;31mNO[0m
Run-time dependency [1mx11[0m found: [1;32mYES[0m [36m1.8.10[0m
Run-time dependency [1mxscrnsaver[0m found: [1;32mYES[0m [36m1.2.4[0m
Run-time dependency [1mxext[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mxpresent[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Run-time dependency [1mxrandr[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Dependency [1mxv[0m skipped: feature [1mxv[0m disabled
Run-time dependency [1mappleframeworks[0m found: [1;32mYES[0m (OpenGL)
Library [1mEGL[0m skipped: feature [1megl-angle-lib[0m disabled
Run-time dependency [1megl[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Library [1mEGL[0m skipped: feature [1megl-android[0m disabled
Dependency [1mwayland-egl[0m skipped: feature [1megl-wayland[0m disabled
Run-time dependency [1mvulkan[0m found: [1;31mNO[0m (tried pkgconfig and system)
Checking for function "[1mvkCreateDisplayPlaneSurfaceKHR[0m" with dependency vulkan: [1;31mNO[0m
Run-time dependency [1mffnvcodec[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Header "[1mOpenGLES/ES3/glext.h[0m" has symbol "[1mGL_RGB32F[0m" : [1;31mNO[0m
Run-time dependency [1mlibva[0m found: [1;31mNO[0m (tried pkgconfig, framework and cmake)
Dependency [1mlibva-drm[0m skipped: feature [1mvaapi-drm[0m disabled
Dependency [1mlibva-wayland[0m skipped: feature [1mvaapi-wayland[0m disabled
Dependency [1mlibva-x11[0m skipped: feature [1mvaapi-x11[0m disabled
Dependency [1mlibva-win32[0m skipped: feature [1mvaapi-win32[0m disabled
Dependency [1mvdpau[0m skipped: feature [1mvdpau[0m disabled
Dependency [1mappleframeworks (modules: CoreVideo)[0m skipped: feature [1mvideotoolbox-pl[0m disabled
Program [1m/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/macos-sdk-version.py[0m found: [1;32mYES[0m (/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/macos-sdk-version.py)
[1mMessage:[0m Detected macOS sdk path: /nix/store/chm77nb9a51ys9hkwybv9gydai8cjz7c-SDKs/MacOSX11.0.sdk
[1mMessage:[0m Detected macOS SDK: 11.0
Objective-C compiler for the host machine: [1mclang[0m (clang 15.0.7)
Objective-C linker for the host machine: [1mclang[0m ld64 951.9
Program [1mxcrun[0m found: [1;32mYES[0m (/nix/store/90845kalmj13zyhyik35r7dhd68zlw06-xcrun/bin/xcrun)
Program [1m/nix/store/mms5vi0wxy511i9faihkrzalzpfk0gfi-swift-wrapper-5.8/bin/swift[0m found: [1;32mYES[0m (/nix/store/mms5vi0wxy511i9faihkrzalzpfk0gfi-swift-wrapper-5.8/bin/swift)
[1mMessage:[0m Detected Swift version: 5.8
Has header "[1mAppKit/NSTouchBar.h[0m" : [1;32mYES[0m
Program [1m/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/macos-swift-lib-directory.py[0m found: [1;32mYES[0m (/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/macos-swift-lib-directory.py)
[1mMessage:[0m Detected Swift library directory: /nix/store/fy5iaswz9jxmx5gj9av87l6parsmb4j7-swift-5.8-lib/lib/swift/macosx
Program [1mrst2man[0m found: [1;32mYES[0m (/nix/store/clxc3wi11ldrmxcp4k0j1318mpc9s3cn-python3.12-docutils-0.21.2/bin/rst2man)
Program [1mrst2html rst2html.py[0m skipped: feature [1mhtml-build[0m disabled
Program [1mrst2pdf[0m skipped: feature [1mpdf-build[0m disabled
Configuring [1mconfig.h[0m using configuration
[1mMessage:[0m List of enabled features: avfoundation bsd-fstatfs build-date caca cocoa coreaudio cplugins darwin ffmpeg gl gl-cocoa glob glob-posix gpl iconv javascript jpeg lcms2 libarchive libass libavdevice libbluray libdl libplacebo lua mac-thread-name macos-10-15-4-features macos-11-features macos-cocoa-cb macos-media-player macos-touchbar openal posix posix-shm rubberband rubberband-3 swift uchardet vector videotoolbox-gl zimg zimg-st428 zlib
Fetching value of define "[1mMPV_CLIENT_API_VERSION[0m" : (((2) << 16) | (3) | 0UL)
Compiler for C supports link arguments -Wl,-Bsymbolic: [1;31mNO[0m
Program [1m/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/osxbundle.py[0m found: [1;32mYES[0m (/private/tmp/nix-build-mpv-0.39.0.drv-0/source/TOOLS/osxbundle.py)
Build targets in project: [1m28[0m

mpv [36m0.39.0[0m

    d3d11          : [1;31mNO[0m
    javascript     : [1;32mYES[0m
    libmpv         : [1;32mYES[0m
    lua            : [1;32mYES[0m
    opengl         : [1;32mYES[0m
    vulkan         : [1;31mNO[0m
    wayland        : [1;31mNO[0m
    x11            : [1;31mNO[0m

  [1mUser defined options[0m
    auto_features  : auto
    bindir         : /nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/bin
    buildtype      : plain
    default_library: shared
    includedir     : /nix/store/fsz00ybfxyb7zl9r1bhcf9cgxjcwj3i8-mpv-0.39.0-dev/include
    infodir        : /nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/share/info
    libdir         : /nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/lib
    libexecdir     : /nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/libexec
    localedir      : /nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/share/locale
    mandir         : /nix/store/a004hb779xvgvsk6h2ylqm7b2g60spmx-mpv-0.39.0-man/share/man
    prefix         : /nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0
    sbindir        : /nix/store/97n0a90n763qisy14k0n60q6ld4grcba-mpv-0.39.0/sbin
    wrap_mode      : nodownload
    cdda           : disabled
    dvbin          : disabled
    dvdnav         : disabled
    libarchive     : enabled
    libmpv         : true
    macos-cocoa-cb : enabled
    manpage-build  : enabled
    openal         : enabled
    sdl2           : disabled
    swift-build    : enabled
    videotoolbox-pl: disabled

Found ninja-1.12.1 at /nix/store/s1z911x3lzbblaflglqrgb9nplvsfzmz-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/242] Generating common/version.h with a custom command
[2/242] Generating ebml_types.h with a custom command
[3/242] Generating ebml_defs.inc with a custom command
[4/242] Generating player/lua/assdraw.lua with a custom command
[5/242] Generating etc/mpv-icon-8bit-32x32.png with a custom command
[6/242] Generating player/lua/defaults.lua with a custom command
[7/242] Generating etc/input.conf with a custom command
[8/242] Generating etc/builtin.conf with a custom command
[9/242] Generating player/javascript/defaults.js with a custom command
[10/242] Generating etc/mpv-icon-8bit-16x16.png with a custom command
[11/242] Generating player/lua/options.lua with a custom command
[12/242] Generating etc/mpv-icon-8bit-64x64.png with a custom command
[13/242] Generating etc/mpv-icon-8bit-128x128.png with a custom command
[14/242] Generating player/lua/ytdl_hook.lua with a custom command
[15/242] Generating player/lua/osc.lua with a custom command
[16/242] Generating player/lua/stats.lua with a custom command
[17/242] Generating player/lua/console.lua with a custom command
[18/242] Generating player/lua/auto_profiles.lua with a custom command
[19/242] Generating player/lua/input.lua with a custom command
[20/242] Generating player/lua/select.lua with a custom command
[21/242] Generating player/lua/fzy.lua with a custom command
[22/242] Generating sub/osd_font.otf with a custom command
[23/242] Generating TOOLS/osxbundle/osxbundle with a custom command
[24/242] Compiling C object mpv.p/osdep_main-fn-mac.c.o
[25/242] Generating manpages with a custom command
[26/242] Generating osdep/mac/swift_targets with a custom command
FAILED: osdep/mac/swift.swiftmodule osdep/mac/swift.h osdep/mac/swift.o
/nix/store/mms5vi0wxy511i9faihkrzalzpfk0gfi-swift-wrapper-5.8/bin/swift -frontend -c -sdk /nix/store/chm77nb9a51ys9hkwybv9gydai8cjz7c-SDKs/MacOSX11.0.sdk -enable-objc-interop -emit-objc-header -parse-as-library -O -D HAVE_MACOS_10_15_4_FEATURES -D HAVE_MACOS_11_FEATURES -D HAVE_MACOS_COCOA_CB -D HAVE_MACOS_TOUCHBAR -D HAVE_MACOS_MEDIA_PLAYER -module-name swift -emit-module-path osdep/mac/swift.swiftmodule -import-objc-header /private/tmp/nix-build-mpv-0.39.0.drv-0/source/osdep/mac/app_bridge_objc.h -emit-objc-header-path osdep/mac/swift.h -o osdep/mac/swift.o ../osdep/mac/application.swift ../osdep/mac/app_hub.swift ../osdep/mac/event_helper.swift ../osdep/mac/input_helper.swift ../osdep/mac/libmpv_helper.swift ../osdep/mac/log_helper.swift ../osdep/mac/menu_bar.swift ../osdep/mac/option_helper.swift ../osdep/mac/precise_timer.swift ../osdep/mac/presentation.swift ../osdep/mac/swift_compat.swift ../osdep/mac/swift_extensions.swift ../osdep/mac/type_helper.swift ../video/out/mac/common.swift ../video/out/mac/title_bar.swift ../video/out/mac/view.swift ../video/out/mac/window.swift ../video/out/cocoa_cb_common.swift ../video/out/mac/gl_layer.swift ../osdep/mac/remote_command_center.swift ../osdep/mac/touch_bar.swift -I. -I/private/tmp/nix-build-mpv-0.39.0.drv-0/source -I/nix/store/409zncmgji52kg643w8b2fymn0zl9hmp-libplacebo-7.349.0/include -I/nix/store/10ylmxvkisc5l75n0m0lmhr2hw3cyn68-ffmpeg-6.1.2-dev/include
../osdep/mac/input_helper.swift:77:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:102:21: error: value of type 'NSCondition' has no member 'withLock'
        return lock.withLock {
               ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:123:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:133:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:157:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:164:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:172:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:179:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:253:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:278:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:285:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock {
        ~~~~ ^~~~~~~~
../osdep/mac/input_helper.swift:292:14: error: value of type 'NSCondition' has no member 'withLock'
        lock.withLock { while input == nil { lock.wait() } }
        ~~~~ ^~~~~~~~
../osdep/mac/libmpv_helper.swift:134:20: warning: 'CGLFlushDrawable' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
        if !skip { CGLFlushDrawable(ctx) }
                   ^
../video/out/mac/title_bar.swift:37:29: warning: 'light' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            if material == .light || material == .dark || material == .mediumLight || material == .ultraDark {
                            ^
../video/out/mac/title_bar.swift:37:51: warning: 'dark' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            if material == .light || material == .dark || material == .mediumLight || material == .ultraDark {
                                                  ^
../video/out/mac/title_bar.swift:37:72: warning: 'mediumLight' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            if material == .light || material == .dark || material == .mediumLight || material == .ultraDark {
                                                                       ^
../video/out/mac/title_bar.swift:37:100: warning: 'ultraDark' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            if material == .light || material == .dark || material == .mediumLight || material == .ultraDark {
                                                                                                   ^
../video/out/mac/title_bar.swift:211:53: warning: 'dark' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
        case "14", "dark":                  return .dark
                                                    ^
../video/out/mac/title_bar.swift:212:53: warning: 'light' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
        case "15", "light":                 return .light
                                                    ^
../video/out/mac/title_bar.swift:213:53: warning: 'mediumLight' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
        case "16", "mediumLight":           return .mediumLight
                                                    ^
../video/out/mac/title_bar.swift:214:53: warning: 'ultraDark' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
        case "17", "ultraDark":             return .ultraDark
                                                    ^
../video/out/mac/view.swift:34:9: warning: 'wantsBestResolutionOpenGLSurface' was deprecated in macOS 10.14: Use NSOpenGLView instead.
        wantsBestResolutionOpenGLSurface = true
        ^
../video/out/mac/view.swift:35:9: warning: 'wantsExtendedDynamicRangeOpenGLSurface' was deprecated in macOS 10.14: Use NSOpenGLView instead.
        wantsExtendedDynamicRangeOpenGLSurface = true
        ^
../video/out/mac/gl_layer.swift:70:16: warning: 'CAOpenGLLayer' was deprecated in macOS 10.14: OpenGL is deprecated
class GLLayer: CAOpenGLLayer {
               ^
../video/out/mac/gl_layer.swift:116:9: warning: 'CGLSetParameter' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
        CGLSetParameter(cglContext, kCGLCPSwapInterval, &i)
        ^
../video/out/mac/gl_layer.swift:189:13: warning: 'NSDisableScreenUpdates()' was deprecated in macOS 10.11: As of 10.11 it is not generally necessary to take explicit action to achieve visual atomicity. +[NSAnimationContext runAnimationGroup:] and other similar methods can be used when a stronger than normal need for visual atomicity is required. The NSAnimationContext methods do not suffer from the same performance problems as NSDisableScreenUpdates.
            NSDisableScreenUpdates()
            ^
../video/out/mac/gl_layer.swift:196:13: warning: 'NSEnableScreenUpdates()' was deprecated in macOS 10.11: As of 10.11 it is not generally necessary to take explicit action to achieve visual atomicity. +[NSAnimationContext runAnimationGroup:] and other similar methods can be used when a stronger than normal need for visual atomicity is required. The NSAnimationContext methods do not suffer from the same performance problems as NSEnableScreenUpdates.
            NSEnableScreenUpdates()
            ^
../video/out/mac/gl_layer.swift:292:23: warning: 'CGLChoosePixelFormat' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
                err = CGLChoosePixelFormat(format, &pix, &npix)
                      ^
../video/out/mac/gl_layer.swift:308:36: warning: 'CGLErrorString' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
        let errS = String(cString: CGLErrorString(err))
                                   ^
../video/out/mac/gl_layer.swift:321:21: warning: 'CGLCreateContext' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
        let error = CGLCreateContext(pixelFormat, nil, &context)
                    ^
../video/out/mac/gl_layer.swift:324:40: warning: 'CGLErrorString' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
            let errS = String(cString: CGLErrorString(error))
                                       ^
ninja: build stopped: subcommand failed.

</pre>
