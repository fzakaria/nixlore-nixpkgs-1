From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Sun, 22 Sep 2024 11:25:11 +0000
Message-ID: <341219.c2366734748@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2366734748
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that builds, but steam crashes now
```
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libEGL_nvidia.so.0 and libEGL_nvidia.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libGLESv1_CM_nvidia.so.1 and libGLESv1_CM_nvidia.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libGLESv2_nvidia.so.2 and libGLESv2_nvidia.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libGLX_nvidia.so.0 and libGLX_nvidia.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libcuda.so.1 and libcuda.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvcuvid.so.1 and libnvcuvid.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-allocator.so.1 and libnvidia-allocator.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-egl-gbm.so.1 and libnvidia-egl-gbm.so.1.1.1 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-egl-wayland.so.1 and libnvidia-egl-wayland.so.1.1.13 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-encode.so.1 and libnvidia-encode.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-fbc.so.1 and libnvidia-fbc.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-ml.so.1 and libnvidia-ml.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-nvvm.so.4 and libnvidia-nvvm.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-opencl.so.1 and libnvidia-opencl.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-opticalflow.so.1 and libnvidia-opticalflow.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: libraries libnvidia-ptxjitcompiler.so.1 and libnvidia-ptxjitcompiler.so.560.35.03 in directory /lib32 have same soname but different type.
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-ptxjitcompiler.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-opticalflow.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-opencl.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-nvvm.so.4
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-ml.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-fbc.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-encode.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-egl-wayland.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-egl-gbm.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvidia-allocator.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libnvcuvid.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libcuda.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libGLX_nvidia.so.0
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libGLESv2_nvidia.so.2
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libGLESv1_CM_nvidia.so.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't unlink /lib32/libEGL_nvidia.so.0
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-ptxjitcompiler.so.1 to libnvidia-ptxjitcompiler.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-opticalflow.so.1 to libnvidia-opticalflow.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-opencl.so.1 to libnvidia-opencl.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-nvvm.so.4 to libnvidia-nvvm.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-ml.so.1 to libnvidia-ml.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-fbc.so.1 to libnvidia-fbc.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-encode.so.1 to libnvidia-encode.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-egl-wayland.so.1 to libnvidia-egl-wayland.so.1.1.13
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-egl-gbm.so.1 to libnvidia-egl-gbm.so.1.1.1
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-allocator.so.1 to libnvidia-allocator.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvcuvid.so.1 to libnvcuvid.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libcuda.so.1 to libcuda.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libGLX_nvidia.so.0 to libGLX_nvidia.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libGLESv2_nvidia.so.2 to libGLESv2_nvidia.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libGLESv1_CM_nvidia.so.1 to libGLESv1_CM_nvidia.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libEGL_nvidia.so.0 to libEGL_nvidia.so.560.35.03
steam.sh[65097]: Running Steam on nixos 24.11 64-bit
steam.sh[65097]: STEAM_RUNTIME is enabled automatically
setup.sh[65167]: Steam runtime environment up-to-date!
steam.sh[65097]: Steam client's requirements are satisfied
[2024-09-22 13:20:46] Startup - updater built Sep 17 2024 20:02:19
[2024-09-22 13:20:46] Startup - Steam Client launched with: '/home/marie/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
09/22 13:20:46 minidumps folder is set to /tmp/dumps
09/22 13:20:46 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(65216)
[2024-09-22 13:20:46] Loading cached metrics from disk (/home/marie/.local/share/Steam/package/steam_client_metrics.bin)
[2024-09-22 13:20:46] Using the following download hosts for Public, Realm steamglobal
[2024-09-22 13:20:46] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
[2024-09-22 13:20:46] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
[2024-09-22 13:20:46] 3. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2024-09-22 13:20:46] Verifying installation...
[2024-09-22 13:20:46] Verification complete
UpdateUI: skip show logo
Steam logging initialized: directory: /home/marie/.local/share/Steam/logs

XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf0928840
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf0927000
steamwebhelper.sh[65222]: Using supervisor /home/marie/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[65222]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/marie/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
src/vgui2/src/surface_linux.cpp (1954) : glXChooseVisual failed
src/vgui2/src/surface_linux.cpp (1954) : glXChooseVisual failed
src/vgui2/src/surface_linux.cpp (1954) : Fatal assert; application exiting
src/vgui2/src/surface_linux.cpp (1954) : Fatal assert; application exiting
09/22 13:20:46 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(65216)
steamwebhelper.sh[65222]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[65222]: Starting steamwebhelper with Sniper steam runtime at /home/marie/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
assert_20240922132046_7.dmp[65266]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240922132046_7.dmp
```
