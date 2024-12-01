From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 01 Dec 2024 05:58:07 +0000
Message-ID: <350069.c2509588032@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2509588032
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey with 0.21.1, I noticed with the dashboard it's actually saying the nvenc support is not even compiled! 🤔 I wonder why that is
```
❯ wivrn-dashboard
Adding translator for  QLocale(English, Latin, United States)
Server stopped
Starting server
Headset disconnected
WiVRn 0.21.1 starting
For Steam games, set command to PRESSURE_VESSEL_FILESYSTEMS_RW=$XDG_RUNTIME_DIR/wivrn/comp_ipc %command%
Server started
Headset disconnected
Service published: ryzennova
Tagged version 0.21.1
Downloading metadata from https://api.github.com/repos/WiVRn/WiVRn/releases/tags/0.21.1
Client connected
Server started, PID 3538001
 INFO [ipc_server_main]  '0.21.1' starting up...
Launching /home/novaviper/Desktop/Beat Saber.desktop
With args:
    "/home/novaviper/Desktop/Beat Saber.desktop"
/home/novaviper/Desktop/Beat Saber.desktop: line 1: [Desktop: command not found
/home/novaviper/Desktop/Beat Saber.desktop: line 2: Saber: command not found
/home/novaviper/Desktop/Beat Saber.desktop: line 3: this: command not found
/home/novaviper/Desktop/Beat Saber.desktop: line 4: steam://rungameid/620980: No such file or directory
Application exited, exit status 0
DEBUG [comp_main_create_system_compositor] Doing init 0x55c010693b90
 WARN [compositor_check_and_prepare_xdev] Had to fill in meshuv on xdev 'WiVRn HMD', this should be done in the driver.
Inhibiting sleep
Received variant type (h)
File descriptor 17
Headset connected
 INFO [create_device] Created device and COMPUTE queue with QUEUE_GLOBAL_PRIORITY_MEDIUM.
 INFO [vk_print_device_info] Device info:
        name: NVIDIA GeForce RTX 2060
        vendor: 0x10de
        product: 0x1f08
        deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
        apiVersion: 1.3.289
        driverVersion: 0x8d4e4040
 INFO [vk_print_features_info] Features:
        timestamp_compute_and_graphics: true
        timestamp_period: 1.000000
        timestamp_valid_bits: 64
        timeline_semaphore: true
 INFO [vk_print_external_handles_info] Supported images:
        VK_EXTERNAL_MEMORY_HANDLE_TYPE_OPAQUE_FD_BIT:
                color import=true export=true
                depth import=true export=true
 INFO [vk_print_external_handles_info] Supported fences:
        VK_EXTERNAL_FENCE_HANDLE_TYPE_SYNC_FD_BIT: true
        VK_EXTERNAL_FENCE_HANDLE_TYPE_OPAQUE_FD_BIT: true
 INFO [vk_print_external_handles_info] Supported semaphores:
        VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(binary): true
        VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(binary): true
        VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(timeline): false
        VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(timeline): true
 WARN [fill_defaults] nvidia GPU detected, but nvenc support not compiled
 INFO [comp_vulkan_formats_log] Supported formats:
        VK_FORMAT_R16G16B16A16_UNORM: true
        VK_FORMAT_R16G16B16A16_SFLOAT: true
        VK_FORMAT_R16G16B16_UNORM: false
        VK_FORMAT_R16G16B16_SFLOAT: false
        VK_FORMAT_R8G8B8A8_SRGB: true
        VK_FORMAT_B8G8R8A8_SRGB: true
        VK_FORMAT_R8G8B8_SRGB: false
        VK_FORMAT_R8G8B8A8_UNORM: true
        VK_FORMAT_B8G8R8A8_UNORM: true
        VK_FORMAT_R8G8B8_UNORM: false
        VK_FORMAT_B8G8R8_UNORM: false
        VK_FORMAT_R5G6B5_UNORM_PACK16: true
        VK_FORMAT_R32_SFLOAT: true
        VK_FORMAT_D32_SFLOAT: true
        VK_FORMAT_D16_UNORM: true
        VK_FORMAT_X8_D24_UNORM_PACK32: true
        VK_FORMAT_D24_UNORM_S8_UINT: true
        VK_FORMAT_D32_SFLOAT_S8_UINT: true
        VK_FORMAT_S8_UINT: true
 WARN [u_linux_try_to_set_realtime_priority_on_thread] Could not raise priority for thread 'Multi Client Module'
 INFO [print_linux_end_user_started_information]
################################################################################
#                                                                              #
#                        The Monado service has started.                       #
#                                                                              #
################################################################################

```
