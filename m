From: "matteobongio" <matteobongio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan not working on switchable nvidia graphics on System76 Gazelle
Date: Thu, 11 Jul 2024 09:36:59 +0000
Message-ID: <321995.c2222478504@nixpkgs.nixlore.dev>
In-Reply-To: <321995@nixpkgs.nixlore.dev>
References: <321995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321995#issuecomment-2222478504
X-GitHub-Login: matteobongio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran flake update on my nixos configuration, now I have different error outputs:

```
─λ vkcube-wayland
Selected GPU 1: NVIDIA GeForce RTX 3050 Laptop GPU, type: DiscreteGpu
Could not find both graphics and present queues

─λ nvidia-offload vulkaninfo --summary
WARNING: [Loader Message] Code 0 : loader_add_layer_properties: 'layers' tag not supported until file version 1.0.1, but /run/opengl-driver/share/vulkan/implicit_layer.d/nvidia_layers.json is reporting version 1
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/wis0bx9jxzcklxpmh1lhsg325g70wxns-mesa-24.1.2-drivers/lib/libvulkan_dzn.so. Skipping this driver.
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/wis0bx9jxzcklxpmh1lhsg325g70wxns-mesa-24.1.2-drivers/lib/libvulkan_virtio.so. Skipping this driver.
ERROR while creating surface for extension VK_KHR_xcb_surface : /build/source/vulkaninfo/./vulkaninfo.h:245:vkGetPhysicalDeviceSurfacePresentModesKHR failed with ERROR_UNKNOWN
ERROR while creating surface for extension VK_KHR_xlib_surface : /build/source/vulkaninfo/./vulkaninfo.h:245:vkGetPhysicalDeviceSurfacePresentModesKHR failed with ERROR_UNKNOWN
```
