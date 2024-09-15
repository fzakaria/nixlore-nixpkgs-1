From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 15 Sep 2024 03:14:11 +0000
Message-ID: <308097.c2351329524@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2351329524
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it working for y'all?
> 
> When I press launch SteamVR it crashes with this error, not very descriptive:
> 
> ```
> [16:44:03.207 INFO winit::platform_impl::platform::x11::window] Guessed window scale factor: 1
> [16:45:20.985 WARN alvr_dashboard::steamvr_launcher::linux_steamvr] For functioning VR you need insert following into SteamVR and ALL (!) games commandline options:
> [16:45:20.986 WARN alvr_dashboard::steamvr_launcher::linux_steamvr] __GLX_VENDOR_LIBRARY_NAME=nvidia __NV_PRIME_RENDER_OFFLOAD=1 __VK_LAYER_NV_optimus=NVIDIA_only VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/nvidia_icd.json %command%
> [16:45:20.999 INFO alvr_dashboard::steamvr_launcher::linux_steamvr] GPU supports H264 profile.
> [16:45:20.999 INFO alvr_dashboard::steamvr_launcher::linux_steamvr] GPU supports HEVC profile.
> libva info: VA-API version 1.22.0
> libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
> libva info: Found init function __vaDriverInit_1_22
> libva info: va_openDriver() returns 0
> [16:45:21.009 INFO alvr_dashboard::steamvr_launcher::linux_steamvr] GPU Encoder vendor: Mesa Gallium driver 24.1.5 for AMD Radeon Graphics (radeonsi, raphael_mendocino, LLVM 18.1.8, DRM 3.57, 6.10.6)
> [16:45:21.009 INFO alvr_dashboard::steamvr_launcher::linux_steamvr] AV1 profile does not contain encoding entrypoint. You unlikely to have hardware encoding for it.
> [1]    5831 segmentation fault (core dumped)  alvr_dashboard
> ```

That looks like an error to do with AV1 try using h264 or HEVC.
