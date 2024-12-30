From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: looking-glass-client-B7-rc1
Date: Mon, 30 Dec 2024 15:36:09 +0000
Message-ID: <369430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369430
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build looking-glass-client-B7-rc1

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hkzn9452mjnl1g5bclchck31igixai3k-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/share/doc/looking-glass-client -DCMAKE_INSTALL_INFODIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/9wj829g8xhf48sggprqdn3d45xgd232r-looking-glass-client-B7-rc1 -DOPTIMIZE_FOR_NATIVE=OFF
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test COMPILER_SUPPORTS_MARCH_X86_64_V2
-- Performing Test COMPILER_SUPPORTS_MARCH_X86_64_V2 - Success
-- Found PkgConfig: /nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'fontconfig'
--   Found fontconfig, version 2.15.0
-- BFD libs: /nix/store/fw1wj32gjs0v8y23p86pma611vx63z2i-binutils-2.43.1-lib/lib/libbfd.so
-- Found BFD: /nix/store/fw1wj32gjs0v8y23p86pma611vx63z2i-binutils-2.43.1-lib/lib/libbfd.so
-- BFD libs: /nix/store/fw1wj32gjs0v8y23p86pma611vx63z2i-binutils-2.43.1-lib/lib/libbfd.so
-- Checking for modules 'spice-protocol;nettle;hogweed'
--   Found spice-protocol, version 0.14.4
--   Found nettle, version 3.10
--   Found hogweed, version 3.10
[0mCMake Deprecation Warning at /build/source/repos/cimgui/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.

[0m
-- Checking for modules 'wayland-client;wayland-cursor;xkbcommon'
--   Found wayland-client, version 1.23.1
--   Found wayland-cursor, version 1.23.1
--   Found xkbcommon, version 1.7.0
-- Checking for modules 'wayland-client;wayland-cursor;xkbcommon'
--   Found wayland-client, version 1.23.1
--   Found wayland-cursor, version 1.23.1
--   Found xkbcommon, version 1.7.0
-- Checking for module 'libdecor-0'
--   No package 'libdecor-0' found
-- Checking for modules 'x11;xi;xfixes;xscrnsaver;xinerama;xcursor;xpresent;xkbcommon'
--   Found x11, version 1.8.10
--   Found xi, version 1.8.2
--   Found xfixes, version 6.0.1
--   Found xscrnsaver, version 1.2.4
--   Found xinerama, version 1.1.5
--   Found xcursor, version 1.2.3
--   Found xpresent, version 1.0.1
--   Found xkbcommon, version 1.7.0
-- Checking for modules 'egl;gl'
--   Found egl, version 1.5
--   Found gl, version 1.2
-- Checking for module 'wayland-egl'
--   Found wayland-egl, version 18.1.0
-- Using awk: /nix/store/a3c47r5z1q2c4rz0kvq8hlilkhx2s718-gawk-5.3.1/bin/gawk
-- Checking for module 'gl'
--   Found gl, version 1.2
-- Checking for module 'libpipewire-0.3'
--   Found libpipewire-0.3, version 1.2.7
-- Checking for module 'libpulse'
--   Found libpulse, version 17.0
-- Checking for module 'samplerate'
--   Found samplerate, version 0.2.2
-- The following features have been enabled:

 * ENABLE_OPENGL, Legacy OpenGL renderer.
 * ENABLE_EGL, EGL renderer.
 * ENABLE_BACKTRACE, Backtrace support.
 * ENABLE_PIPEWIRE, PipeWire audio support.
 * ENABLE_PULSEAUDIO, PulseAudio audio support.
 * ENABLE_X11, X11 support.
 * ENABLE_WAYLAND, Wayland support.

-- The following features have been disabled:

 * OPTIMIZE_FOR_NATIVE, Optimized for x86-64-v2
 * ENABLE_ASAN, AddressSanitizer support.
 * ENABLE_UBSAN, UndefinedBehaviorSanitizer support.
 * ENABLE_LIBDECOR, libdecor support.

-- Configuring done (1.8s)
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/source/client/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
[  0%] [34m[1mCreating object from lg-logo.svg[0m
[  1%] [34m[1mCreating object from no-input-cursor/16.xcur[0m
[  2%] [34m[1mCreating object from status/spice.svg[0m
[  3%] [34m[1mGenerating ../../../wayland/wayland-xdg-shell-client-protocol.h[0m
[  3%] [34m[1mCreating object from no-input-cursor/32.xcur[0m
[  3%] [34m[1mGenerating ../../../wayland/wayland-idle-inhibit-unstable-v1-client-protocol.c[0m
[  4%] [34m[1mGenerating ../../../wayland/wayland-keyboard-shortcuts-inhibit-unstable-v1-client-protocol.h[0m
[  5%] [34m[1mGenerating ../../../wayland/wayland-idle-inhibit-unstable-v1-client-protocol.h[0m
[  5%] [34m[1mGenerating ../../../wayland/wayland-keyboard-shortcuts-inhibit-unstable-v1-client-protocol.c[0m
[  5%] [34m[1mCreating object from status/recording.svg[0m
[  5%] [34m[1mGenerating ../../../wayland/wayland-pointer-constraints-unstable-v1-client-protocol.c[0m
[  6%] [34m[1mGenerating ../../../wayland/wayland-pointer-constraints-unstable-v1-client-protocol.h[0m
[  6%] [34m[1mGenerating ../../../wayland/wayland-presentation-time-client-protocol.c[0m
[  6%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/debug.c.o[0m
[  6%] [32mBuilding C object LGMP/CMakeFiles/lgmp.dir/src/host.c.o[0m
[  7%] [32mBuilding C object LGMP/CMakeFiles/lgmp.dir/src/client.c.o[0m
[  8%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/ps.c.o[0m
[ 10%] [32mBuilding CXX object cimgui/CMakeFiles/cimgui.dir/cimgui.cpp.o[0m
[ 10%] [34m[1mGenerating ../../../wayland/wayland-presentation-time-client-protocol.h[0m
[ 10%] [34m[1mGenerating ../../../wayland/wayland-relative-pointer-unstable-v1-client-protocol.c[0m
[ 10%] [32mBuilding CXX object cimgui/CMakeFiles/cimgui.dir/imgui/imgui.cpp.o[0m
[ 10%] [32mBuilding C object LGMP/CMakeFiles/lgmp.dir/src/status.c.o[0m
[ 10%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/crash.c.o[0m
[ 11%] [32mBuilding CXX object cimgui/CMakeFiles/cimgui.dir/imgui/imgui_demo.cpp.o[0m
[ 11%] [32mBuilding CXX object cimgui/CMakeFiles/cimgui.dir/imgui/imgui_draw.cpp.o[0m
[ 12%] [34m[1mGenerating ../../../wayland/wayland-relative-pointer-unstable-v1-client-protocol.h[0m
[ 12%] [34m[1mGenerating ../../../wayland/wayland-viewporter-client-protocol.c[0m
[ 13%] [34m[1mGenerating ../../../wayland/wayland-viewporter-client-protocol.h[0m
[ 14%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/sysinfo.c.o[0m
[ 14%] [34m[1mGenerating ../../../wayland/wayland-xdg-activation-v1-client-protocol.c[0m
[ 15%] [34m[1mGenerating ../../../wayland/wayland-xdg-activation-v1-client-protocol.h[0m
[ 15%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/log.c.o[0m
[ 15%] [34m[1mGenerating ../../../wayland/wayland-xdg-decoration-unstable-v1-client-protocol.c[0m
[ 16%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/rsa.c.o[0m
[ 16%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/thread.c.o[0m
[ 17%] [32mBuilding CXX object cimgui/CMakeFiles/cimgui.dir/imgui/imgui_tables.cpp.o[0m
[ 18%] [32m[1mLinking C static library liblg_resources.a[0m
[ 19%] [34m[1mGenerating ../../../wayland/wayland-xdg-decoration-unstable-v1-client-protocol.h[0m
[ 19%] [34m[1mGenerating ../../../wayland/wayland-xdg-output-unstable-v1-client-protocol.c[0m
[ 20%] [34m[1mGenerating ../../../wayland/wayland-xdg-output-unstable-v1-client-protocol.h[0m
[ 20%] Built target lg_resources
[ 20%] [34m[1mGenerating ../../../wayland/wayland-xdg-shell-client-protocol.c[0m
[ 20%] [32mBuilding CXX object cimgui/CMakeFiles/cimgui.dir/imgui/imgui_widgets.cpp.o[0m
[ 21%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/event.c.o[0m
[ 22%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-xdg-shell-client-protocol.c.o[0m
[ 22%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/ivshmem.c.o[0m
[ 22%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-presentation-time-client-protocol.c.o[0m
[ 23%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/time.c.o[0m
[ 25%] [32m[1mLinking C static library liblgmp.a[0m
[ 25%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-viewporter-client-protocol.c.o[0m
[ 25%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/paths.c.o[0m
[ 25%] Built target lgmp
[ 26%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/open.c.o[0m
[ 26%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-xdg-decoration-unstable-v1-client-protocol.c.o[0m
[ 27%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-relative-pointer-unstable-v1-client-protocol.c.o[0m
[ 27%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-pointer-constraints-unstable-v1-client-protocol.c.o[0m
[ 28%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-keyboard-shortcuts-inhibit-unstable-v1-client-protocol.c.o[0m
[ 28%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/queue.c.o[0m
[ 28%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-idle-inhibit-unstable-v1-client-protocol.c.o[0m
[ 29%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-xdg-output-unstable-v1-client-protocol.c.o[0m
[ 29%] [32mBuilding C object common/src/platform/linux/CMakeFiles/lg_common_platform_code.dir/cpuinfo.c.o[0m
[ 29%] [32mBuilding C object displayservers/Wayland/protocol/CMakeFiles/wayland_protocol.dir/__/__/__/wayland/wayland-xdg-activation-v1-client-protocol.c.o[0m
[ 30%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/channel.c.o[0m
[ 30%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/channel_main.c.o[0m
[ 30%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/channel_inputs.c.o[0m
[ 31%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/channel_playback.c.o[0m
[ 31%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/channel_record.c.o[0m
[ 32%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/channel_display.c.o[0m
[ 32%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/channel_cursor.c.o[0m
[ 33%] [32mBuilding C object PureSpice/CMakeFiles/purespice.dir/src/agent.c.o[0m
[ 34%] [32m[1mLinking C static library libwayland_protocol.a[0m
[ 34%] Built target wayland_protocol
[ 35%] [32m[1mLinking C static library liblg_common_platform_code.a[0m
[ 35%] Built target lg_common_platform_code
[ 35%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/option.c.o[0m
[ 35%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/stringutils.c.o[0m
[ 36%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/appstrings.c.o[0m
[ 37%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/stringlist.c.o[0m
[ 38%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/framebuffer.c.o[0m
[ 38%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/KVMFR.c.o[0m
[ 39%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/countedbuffer.c.o[0m
[ 39%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/rects.c.o[0m
[ 40%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/runningavg.c.o[0m
[ 40%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/ringbuffer.c.o[0m
[ 41%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/vector.c.o[0m
[ 41%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/cpuinfo.c.o[0m
[ 42%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/debug.c.o[0m
[ 42%] [32mBuilding C object common/CMakeFiles/lg_common.dir/src/ll.c.o[0m
[ 42%] [32m[1mLinking C static library libpurespice.a[0m
[ 42%] Built target purespice
[ 43%] [32m[1mLinking C static library liblg_common.a[0m
[ 43%] Built target lg_common
[ 44%] [32mBuilding C object displayservers/Wayland/desktops/xdg/CMakeFiles/wayland_desktop_xdg.dir/xdg.c.o[0m
[ 44%] [32mBuilding C object displayservers/X11/CMakeFiles/displayserver_X11.dir/x11.c.o[0m
[ 45%] [32mBuilding C object displayservers/X11/CMakeFiles/displayserver_X11.dir/cursor.c.o[0m
[ 46%] [32mBuilding C object displayservers/X11/CMakeFiles/displayserver_X11.dir/atoms.c.o[0m
[ 46%] [32mBuilding C object displayservers/X11/CMakeFiles/displayserver_X11.dir/clipboard.c.o[0m
[ 46%] [32mBuilding C object displayservers/X11/CMakeFiles/displayserver_X11.dir/wm/default.c.o[0m
[ 47%] [32mBuilding C object audiodevs/PulseAudio/CMakeFiles/audiodev_PulseAudio.dir/pulseaudio.c.o[0m
[ 48%] [32mBuilding C object displayservers/X11/CMakeFiles/displayserver_X11.dir/wm/i3.c.o[0m
[ 48%] [32mBuilding C object audiodevs/PipeWire/CMakeFiles/audiodev_PipeWire.dir/pipewire.c.o[0m
[ 48%] [32m[1mLinking C static library libwayland_desktop_xdg.a[0m
[ 48%] Built target wayland_desktop_xdg
[ 49%] [32mBuilding C object displayservers/Wayland/desktops/CMakeFiles/wayland_desktops.dir/__/__/__/src/wayland_desktops.c.o[0m
[ 49%] [32m[1mLinking C static library libaudiodev_PulseAudio.a[0m
[ 49%] [32m[1mLinking C static library libwayland_desktops.a[0m
[ 49%] Built target audiodev_PulseAudio
[ 49%] Built target wayland_desktops
[ 49%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/activation.c.o[0m
[ 49%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/idle.c.o[0m
[ 49%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/cursor.c.o[0m
[ 50%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/poll.c.o[0m
[ 51%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/gl.c.o[0m
[ 51%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/output.c.o[0m
[ 52%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/clipboard.c.o[0m
[ 53%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/input.c.o[0m
[ 53%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/presentation.c.o[0m
[ 54%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/state.c.o[0m
[ 54%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/registry.c.o[0m
[ 54%] [32m[1mLinking C static library libdisplayserver_X11.a[0m
[ 55%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/wayland.c.o[0m
[ 55%] [32mBuilding C object displayservers/Wayland/CMakeFiles/displayserver_Wayland.dir/window.c.o[0m
[ 55%] Built target displayserver_X11
[ 56%] [32m[1mLinking C static library libdisplayserver_Wayland.a[0m
[ 56%] Built target displayserver_Wayland
[ 57%] [32mBuilding C object displayservers/CMakeFiles/displayservers.dir/__/src/displayservers.c.o[0m
[ 57%] [32m[1mLinking C static library libaudiodev_PipeWire.a[0m
[ 57%] [32m[1mLinking C static library libdisplayservers.a[0m
[ 57%] Built target audiodev_PipeWire
[ 58%] [32mBuilding C object audiodevs/CMakeFiles/audiodevs.dir/__/src/audiodev.c.o[0m
[ 58%] Built target displayservers
[ 58%] [32m[1mLinking C static library libaudiodevs.a[0m
[ 58%] Built target audiodevs
[ 59%] [32m[1mLinking CXX static library cimgui.a[0m
[ 59%] Built target cimgui
[ 59%] [34m[1mPreprocessing shader shader/basic.vert[0m
[ 61%] [34m[1mPreprocessing shader shader/convert_24bit.frag[0m
[ 59%] [34m[1mPreprocessing shader shader/ffx_fsr1_rcas.frag[0m
[ 61%] [34m[1mPreprocessing shader shader/cursor.vert[0m
[ 61%] [34m[1mPreprocessing shader shader/cursor_rgb.frag[0m
[ 62%] [34m[1mPreprocessing shader shader/cursor_mono.frag[0m
[ 63%] [34m[1mPreprocessing shader shader/desktop.vert[0m
[ 63%] [34m[1mPreprocessing shader shader/damage.vert[0m
[ 64%] [34m[1mPreprocessing shader shader/damage.frag[0m
[ 64%] [34m[1mPreprocessing shader shader/desktop_rgb.frag[0m
[ 64%] [34m[1mCreating #defines from shader/desktop_rgb.frag[0m
[ 65%] [34m[1mPreprocessing shader shader/downscale.frag[0m
[ 65%] [34m[1mPreprocessing shader shader/downscale_lanczos2.frag[0m
[ 65%] [34m[1mPreprocessing shader shader/ffx_cas.frag[0m
[ 66%] [34m[1mPreprocessing shader shader/downscale_linear.frag[0m
[ 68%] [34m[1mPreprocessing shader shader/ffx_fsr1_easu.frag[0m
[ 68%] [32mBuilding CXX object renderers/OpenGL/CMakeFiles/renderer_OpenGL.dir/build/source/repos/cimgui/imgui/backends/imgui_impl_opengl2.cpp.o[0m
[ 67%] [32mBuilding C object renderers/OpenGL/CMakeFiles/renderer_OpenGL.dir/opengl.c.o[0m
[ 68%] [34m[1mCreating object from shader/basic.vert[0m
[ 69%] [34m[1mCreating object from shader/convert_24bit.frag[0m
[ 70%] [34m[1mCreating object from shader/cursor.vert[0m
[ 71%] [34m[1mCreating object from shader/cursor_mono.frag[0m
[ 72%] [34m[1mCreating object from shader/damage.frag[0m
[ 72%] [34m[1mCreating object from shader/desktop_rgb.frag[0m
[ 73%] [34m[1mCreating object from shader/downscale.frag[0m
[ 73%] [34m[1mCreating object from shader/damage.vert[0m
[ 73%] [34m[1mCreating object from shader/downscale_lanczos2.frag[0m
[ 74%] [34m[1mCreating object from shader/desktop.vert[0m
[ 74%] [34m[1mCreating object from shader/cursor_rgb.frag[0m
[ 74%] [34m[1mCreating object from shader/ffx_fsr1_rcas.frag[0m
[ 75%] [34m[1mCreating object from shader/downscale_linear.frag[0m
[ 75%] [34m[1mCreating object from shader/ffx_cas.frag[0m
[ 76%] [34m[1mCreating object from shader/ffx_fsr1_easu.frag[0m
[ 76%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/egl.c.o[0m
[ 77%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/egldebug.c.o[0m
[ 78%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/texture_util.c.o[0m
[ 78%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/texture.c.o[0m
[ 78%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/texture_framebuffer.c.o[0m
[ 79%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/texture_buffer.c.o[0m
[ 79%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/shader.c.o[0m
[ 80%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/texture_dmabuf.c.o[0m
[ 79%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/model.c.o[0m
[ 81%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/desktop.c.o[0m
[ 81%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/desktop_rects.c.o[0m
[ 82%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/cursor.c.o[0m
[ 82%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/framebuffer.c.o[0m
[ 82%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/damage.c.o[0m
[ 83%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/postprocess.c.o[0m
[ 83%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/ffx.c.o[0m
[ 84%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/filter.c.o[0m
[ 84%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/filter_24bit.c.o[0m
[ 85%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/filter_ffx_cas.c.o[0m
[ 85%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/filter_ffx_fsr1.c.o[0m
[ 86%] [32mBuilding C object renderers/EGL/CMakeFiles/renderer_EGL.dir/filter_downscale.c.o[0m
[ 86%] [32mBuilding CXX object renderers/EGL/CMakeFiles/renderer_EGL.dir/build/source/repos/cimgui/imgui/backends/imgui_impl_opengl3.cpp.o[0m
[ 86%] [32m[1mLinking CXX static library librenderer_OpenGL.a[0m
[ 86%] Built target renderer_OpenGL
[ 87%] [32m[1mLinking CXX static library librenderer_EGL.a[0m
[ 87%] Built target renderer_EGL
[ 88%] [32mBuilding C object renderers/CMakeFiles/renderers.dir/__/src/renderers.c.o[0m
[ 88%] [32m[1mLinking CXX static library librenderers.a[0m
[ 88%] Built target renderers
[ 88%] [34m[1mGenerating version.c, _version.c[0m
[ 90%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/audio.c.o[0m
[ 90%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/core.c.o[0m
[ 90%] [34m[1mGenerating version.c, _version.c[0m
[ 90%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/app.c.o[0m
[ 91%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/config.c.o[0m
[ 91%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/keybind.c.o[0m
[ 91%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/main.c.o[0m
[ 91%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/util.c.o[0m
[ 92%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/clipboard.c.o[0m
[ 92%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/kb.c.o[0m
[ 93%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/gl_dynprocs.c.o[0m
[ 93%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/egl_dynprocs.c.o[0m
[ 93%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/overlay_utils.c.o[0m
[ 94%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/eglutil.c.o[0m
[ 95%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/render_queue.c.o[0m
[ 95%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/overlay/splash.c.o[0m
[ 96%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/overlay/alert.c.o[0m
[ 96%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/overlay/fps.c.o[0m
[ 97%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/overlay/graphs.c.o[0m
[ 97%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/overlay/help.c.o[0m
[ 98%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/overlay/config.c.o[0m
[ 98%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/overlay/msg.c.o[0m
[ 99%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/src/overlay/status.c.o[0m
[100%] [32mBuilding C object CMakeFiles/looking-glass-client.dir/version.c.o[0m
In file included from [01m[K/build/source/repos/nanosvg/src/nanosvgrast.h:28[m[K,
                 from [01m[K/build/source/client/src/overlay_utils.c:32[m[K:
[01m[K/build/source/repos/nanosvg/src/nanosvg.h:[m[K In function '[01m[Knsvg__parseTransform[m[K':
[01m[K/build/source/repos/nanosvg/src/nanosvg.h:1656:15:[m[K [01;31m[Kerror: [m[K'[01m[Kt[0][m[K' may be used uninitialized [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Werror=maybe-uninitialized]8;;[m[K]
 1656 |         float [01;31m[Kt[m[K[6];
      |               [01;31m[K^[m[K
compilation terminated due to -Wfatal-errors.
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/looking-glass-client.dir/build.make:265: CMakeFiles/looking-glass-client.dir/src/overlay_utils.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:456: CMakeFiles/looking-glass-client.dir/all] Error 2
make: *** [Makefile:136: all] Error 2

```
## Additional context

## Metadata

## Notify maintainers
@alexbakker @babbaj @j-brn

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369430
