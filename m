From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: cannot no longer set `privateTmp = false;`
Date: Wed, 23 Oct 2024 12:25:46 +0000
Message-ID: <350598.c2431972807@nixpkgs.nixlore.dev>
In-Reply-To: <350598@nixpkgs.nixlore.dev>
References: <350598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350598#issuecomment-2431972807
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure I added

`env VK_LOADER_DEBUG=loader DXVK_HDR=1 gamescope --adaptive-sync --force-grab-cursor --rt -f -W 3840 -H 2160 -r 240 --prefer-vk-device 1002:744c  --hdr-enabled --hdr-debug-force-output -- env MANGOHUD=1 gamemoderun %command% -useallavailablecores`

But it seems like I didn't really get anything

```
pressure-vessel-wrap[571360]: W: Found more than one possible libdrm data directory from provider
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
[gamescope] [Info]  console: gamescope version 3.15.11 (gcc 13.3.0)
[gamescope] [Error] process: Failed to set realtime scheduling.: Operation not permitted
Adding process 571596 for gameID 1240440
[gamescope] [Error] vulkan: vkCreateInstance failed (VkResult: -9)
gamescope: ../src/rendervulkan.cpp:275: bool CVulkanDevice::BInit(VkInstance, VkSurfaceKHR): Assertion `instance' failed.
Uploaded AppInterfaceStats to Steam
Removing process 571596 for gameID 1240440
```
