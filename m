From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: cannot no longer set `privateTmp = false;`
Date: Wed, 23 Oct 2024 12:28:06 +0000
Message-ID: <350598.c2431983037@nixpkgs.nixlore.dev>
In-Reply-To: <350598@nixpkgs.nixlore.dev>
References: <350598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350598#issuecomment-2431983037
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I am

This seems a bit more useful?

```
pressure-vessel-wrap[573060]: W: Found more than one possible libdrm data directory from provider
wine: using kernel write watches, use_kernel_writewatch 1.
fsync: up and running.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
chdir "/home/anthony/.local/share/Steam/steamapps/common/Halo Infinite"
INFO:              Vulkan Loader Version 1.3.290
[gamescope] [Info]  console: gamescope version 3.15.11 (gcc 13.3.0)
[gamescope] [Error] process: Failed to set realtime scheduling.: Operation not permitted
Adding process 573300 for gameID 1240440
INFO:              Found manifest file /run/opengl-driver/share/vulkan/implicit_layer.d/VkLayer_FROG_gamescope_wsi.x86_64.json (file version 1.0.0)
INFO:              Found manifest file /run/opengl-driver/share/vulkan/implicit_layer.d/VkLayer_MESA_device_select.json (file version 1.0.0)
INFO:              Found manifest file /home/anthony/.local/share/vulkan/implicit_layer.d/steamoverlay_i386.json (file version 1.0.0)
INFO:              Found manifest file /home/anthony/.local/share/vulkan/implicit_layer.d/steamoverlay_x86_64.json (file version 1.0.0)
INFO:              Found manifest file /home/anthony/.local/share/vulkan/implicit_layer.d/steamfossilize_i386.json (file version 1.0.0)
INFO:              Found manifest file /home/anthony/.local/share/vulkan/implicit_layer.d/steamfossilize_x86_64.json (file version 1.0.0)
INFO:              Found manifest file /home/anthony/.nix-profile/share/vulkan/implicit_layer.d/MangoHud.x86.json (file version 1.0.0)
INFO:              Found manifest file /home/anthony/.nix-profile/share/vulkan/implicit_layer.d/MangoHud.x86_64.json (file version 1.0.0)
INFO:              Found manifest file /home/anthony/.nix-profile/share/vulkan/implicit_layer.d/libMangoApp.x86.json (file version 1.0.0)
INFO:              Found manifest file /home/anthony/.nix-profile/share/vulkan/implicit_layer.d/libMangoApp.x86_64.json (file version 1.0.0)
INFO:              Found manifest file /run/current-system/sw/share/vulkan/implicit_layer.d/VkLayer_FROG_gamescope_wsi.x86_64.json (file version 1.0.0)
INFO:              Found manifest file /run/opengl-driver-32/share/vulkan/implicit_layer.d/VkLayer_FROG_gamescope_wsi.x86.json (file version 1.0.0)
INFO:              Found manifest file /run/opengl-driver-32/share/vulkan/implicit_layer.d/VkLayer_MESA_device_select.json (file version 1.0.0)
INFO:              Found manifest file /usr/share/vulkan/implicit_layer.d/VkLayer_MESA_device_select.json (file version 1.0.0)
INFO:              Found manifest file /usr/share/vulkan/implicit_layer.d/VkLayer_FROG_gamescope_wsi.x86.json (file version 1.0.0)
INFO:              Found manifest file /usr/share/vulkan/implicit_layer.d/VkLayer_FROG_gamescope_wsi.x86_64.json (file version 1.0.0)
INFO:              Found manifest file /run/opengl-driver/share/vulkan/explicit_layer.d/VkLayer_INTEL_nullhw.json (file version 1.0.0)
INFO:              Found manifest file /run/opengl-driver/share/vulkan/explicit_layer.d/VkLayer_MESA_overlay.json (file version 1.0.0)
INFO:              Found manifest file /run/opengl-driver-32/share/vulkan/explicit_layer.d/VkLayer_INTEL_nullhw.json (file version 1.0.0)
INFO:              Found manifest file /run/opengl-driver-32/share/vulkan/explicit_layer.d/VkLayer_MESA_overlay.json (file version 1.0.0)
INFO:              Found manifest file /usr/share/vulkan/explicit_layer.d/VkLayer_INTEL_nullhw.json (file version 1.0.0)
INFO:              Found manifest file /usr/share/vulkan/explicit_layer.d/VkLayer_MESA_overlay.json (file version 1.0.0)
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_dzn.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_dzn.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_intel_hasvk.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_intel_hasvk.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_intel.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_intel.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_lvp.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_lvp.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_nouveau.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_nouveau.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_radeon.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_radeon.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_virtio.so: undefined symbol: xcb_dri3_get_supported_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_virtio.so. Ignoring this JSON
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_dzn.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_intel_hasvk.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_intel.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_lvp.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_nouveau.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_radeon.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_virtio.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_dzn.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_intel_hasvk.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_intel.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_lvp.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_nouveau.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_radeon.so: wrong ELF class: ELFCLASS32
INFO:              /nix/store/crhaix5m740jd1fnarjfypy2xlr1lnd2-mesa-24.2.4-drivers/lib/libvulkan_virtio.so: wrong ELF class: ELFCLASS32
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_dzn.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_dzn.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_intel_hasvk.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_intel_hasvk.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_intel.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_intel.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_lvp.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_lvp.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_nouveau.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_nouveau.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_radeon.so: undefined symbol: xcb_dri3_get_supported_modifiers_window_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_radeon.so. Ignoring this JSON
ERROR:             /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_virtio.so: undefined symbol: xcb_dri3_get_supported_modifiers
ERROR | DRIVER:    loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_virtio.so. Ignoring this JSON
ERROR | DRIVER:    vkCreateInstance: Found no drivers!
[gamescope] [Error] vulkan: vkCreateInstance failed (VkResult: -9)
gamescope: ../src/rendervulkan.cpp:275: bool CVulkanDevice::BInit(VkInstance, VkSurfaceKHR): Assertion `instance' failed.
Uploaded AppInterfaceStats to Steam
Removing process 573300 for gameID 1240440
```

with `VK_LOADER_DEBUG=error,warn,info`
