From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Thu, 28 Nov 2024 03:32:36 +0000
Message-ID: <350069.c2505197553@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2505197553
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick edit: Also really odd too in the GUI, when I restart it, it actually has NVENC greyed out as an option

Logs of the service running
```
Nov 27 21:28:27 ryzennova systemd[2310]: Started WiVRn XR runtime service.
Nov 27 21:28:27 ryzennova wivrn-server[1036702]: WiVRn 0.21.1 starting
Nov 27 21:28:27 ryzennova wivrn-server[1036702]: For Steam games, set command to PRESSURE_VESSEL_FILESYSTEMS_RW=$XDG_RUNTIME_DIR/wivrn/comp_ipc %command%
Nov 27 21:28:28 ryzennova wivrn-server[1036702]: Service published: ryzennova
Nov 27 21:28:57 ryzennova wivrn-server[1036702]: Client connected
Nov 27 21:28:57 ryzennova wivrn-server[1036702]: Server started, PID 1037389
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_JSON_LOG=FALSE (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: IPC_LOG=info (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:  INFO [ipc_server_main]  '0.21.1' starting up...
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_LOG=warn (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: IPC_EXIT_ON_DISCONNECT=FALSE (off)
Nov 27 21:28:57 ryzennova wivrn-server[1036702]: Failed to issue method call: Unit wivrn-application.service not loaded.
Nov 27 21:28:57 ryzennova .wivrn-server-w[1036702]: ../glib/gmain.c:5892: waitid(pid:1037393, pidfd=12) failed: No child processes (10). See documentation of g_child_watch_source_new() for possible causes.
Nov 27 21:28:57 ryzennova wivrn-server[1036702]: Application exited, exit status 255
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [comp_main_create_system_compositor] Doing init 0x5633284df950
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_DEFAULT_FRAMERATE=60 (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_COMPUTE=TRUE (1)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_DISTORTION_MIP_LEVELS=0 (0)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_XCB_DISPLAY=-1 (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_XCB_FULLSCREEN=FALSE (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_LOG=debug (debug)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_PRINT_MODES=FALSE (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_FORCE_GPU_INDEX=-1 (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_FORCE_CLIENT_GPU_INDEX=-1 (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_DESIRED_MODE=-1 (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_SCALE_PERCENTAGE=100 (100)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_FORCE_NVIDIA_DISPLAY=(null) (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_FORCE_NVIDIA=FALSE (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_FORCE_VK_DISPLAY=-1 (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_FORCE_RANDR=FALSE (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_FORCE_WAYLAND_DIRECT=FALSE (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_FORCE_XCB=FALSE (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_FORCE_WAYLAND=FALSE (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:  WARN [compositor_check_and_prepare_xdev] Had to fill in meshuv on xdev 'WiVRn HMD', this should be done in the driver.
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: XRT_COMPOSITOR_DISABLE_DEFERRED=FALSE (nil)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [compositor_try_window] Target backend (null) initialized!
Nov 27 21:28:57 ryzennova wivrn-server[1036702]: Inhibiting sleep
Nov 27 21:28:57 ryzennova wivrn-server[1036702]: Received variant type (h)
Nov 27 21:28:57 ryzennova wivrn-server[1036702]: File descriptor 17
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_build_instance_extensions] Using optional instance ext VK_EXT_swapchain_colorspace
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [should_skip_optional_instance_ext] Skipping optional instance extension VK_EXT_display_surface_counter because VK_KHR_display is not enabled
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [select_physical_device] Choosing Vulkan device index
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [select_physical_device] Available GPUs
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_print_device_info] GPU index 0
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: NVIDIA GeForce RTX 2060
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10de
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x1f08
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x8d4e4040
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_print_device_info] GPU index 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: llvmpipe (LLVM 18.1.8, 256 bits)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10005
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x0000
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x00000001
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_print_device_info] Selected GPU: 0
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: NVIDIA GeForce RTX 2060
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10de
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x1f08
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x8d4e4040
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_external_memory_dma_buf
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_image_drm_format_modifier
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_queue
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_queue
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h264
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h265
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [filter_device_features] Features:
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         null_descriptor: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         shader_image_gather_extended: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         shader_storage_image_write_without_format: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         timeline_semaphore: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         synchronization_2: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_create_device] Creating video encode queue, family index 4
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_create_device] vkCreateDevice: VK_ERROR_NOT_PERMITTED_KHR (-1000174001)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_create_device] Is CAP_SYS_NICE set? Try: sudo setcap cap_sys_nice+ep monado-service
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [select_physical_device] Choosing Vulkan device index
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [select_physical_device] Available GPUs
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_print_device_info] GPU index 0
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: NVIDIA GeForce RTX 2060
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10de
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x1f08
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x8d4e4040
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_print_device_info] GPU index 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: llvmpipe (LLVM 18.1.8, 256 bits)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10005
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x0000
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x00000001
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_print_device_info] Selected GPU: 0
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: NVIDIA GeForce RTX 2060
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10de
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x1f08
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x8d4e4040
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_external_memory_dma_buf
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_image_drm_format_modifier
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_queue
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_queue
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h264
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h265
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [filter_device_features] Features:
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         null_descriptor: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         shader_image_gather_extended: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         shader_storage_image_write_without_format: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         timeline_semaphore: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         synchronization_2: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_create_device] Creating video encode queue, family index 4
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_create_device] vkCreateDevice: VK_ERROR_NOT_PERMITTED_KHR (-1000174001)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_create_device] Is CAP_SYS_NICE set? Try: sudo setcap cap_sys_nice+ep monado-service
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [select_physical_device] Choosing Vulkan device index
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [select_physical_device] Available GPUs
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_print_device_info] GPU index 0
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: NVIDIA GeForce RTX 2060
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10de
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x1f08
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x8d4e4040
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_print_device_info] GPU index 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: llvmpipe (LLVM 18.1.8, 256 bits)
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10005
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x0000
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x00000001
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_print_device_info] Selected GPU: 0
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: NVIDIA GeForce RTX 2060
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10de
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x1f08
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x8d4e4040
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_external_memory_dma_buf
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_image_drm_format_modifier
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_queue
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_queue
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h264
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h265
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [filter_device_features] Features:
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         null_descriptor: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         shader_image_gather_extended: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         shader_storage_image_write_without_format: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         timeline_semaphore: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         synchronization_2: 1
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [vk_create_device] Creating video encode queue, family index 4
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:  INFO [create_device] Created device and COMPUTE queue with QUEUE_GLOBAL_PRIORITY_MEDIUM.
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:  INFO [vk_print_device_info] Device info:
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         name: NVIDIA GeForce RTX 2060
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         vendor: 0x10de
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         product: 0x1f08
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         apiVersion: 1.3.289
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         driverVersion: 0x8d4e4040
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:  INFO [vk_print_features_info] Features:
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         timestamp_compute_and_graphics: true
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         timestamp_period: 1.000000
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         timestamp_valid_bits: 64
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         timeline_semaphore: true
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:  INFO [vk_print_external_handles_info] Supported images:
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         VK_EXTERNAL_MEMORY_HANDLE_TYPE_OPAQUE_FD_BIT:
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:                 color import=true export=true
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:                 depth import=true export=true
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:  INFO [vk_print_external_handles_info] Supported fences:
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_SYNC_FD_BIT: true
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_OPAQUE_FD_BIT: true
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:  INFO [vk_print_external_handles_info] Supported semaphores:
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(binary): true
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(binary): true
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(timeline): false
Nov 27 21:28:57 ryzennova wivrn-server[1037389]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(timeline): true
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [fill_in_results] Selected 0 with uuid: 83 12 95 7f 6b e4 d6 19 78 91 37 4f 78 dc c2 75
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [fill_in_results] Suggest 0 with uuid: 83 12 95 7f 6b e4 d6 19 78 91 37 4f 78 dc c2 75 to clients
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [render_shaders_load] Shaders loaded!
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [renderer_ensure_images_and_renderings] Creating images and renderings (force_recreate: false).
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: DEBUG [create_images] Creating 3 images.
Nov 27 21:28:57 ryzennova wivrn-server[1037389]: nvenc support not enabled
Nov 27 21:28:57 ryzennova wivrn-server[1036702]: Server exited, exit status 1
Nov 27 21:28:58 ryzennova wivrn-server[1036702]: Service published: ryzennova
```

Module file for WiVRN (added it as an input overlay to my flake)
```
{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: let
  hm-config = config.hm;
in
  {
    disabledModules = lib.singleton "services/video/wivrn.nix";
    imports = ["${inputs.nixpkgs-wivrn}/nixos/modules/services/video/wivrn.nix"];
  }
  // lib.utilMods.mkModule config "wivrn" {
    # Make sure to enable the needed gaming and vr modules
    modules.gaming = {
      enable = true;
      vr.enable = true;
    };

    services.wivrn = {
      enable = true;
      package = pkgs.inputs.nixpkgs-wivrn.packages.${pkgs.system}.wivrn;
      openFirewall = true;
      config.enable = true;

      # Write information to /etc/xdg/openxr/1/active_runtime.json, VR applications
      # will automatically read this and work with WiVRn (Note: This does not currently
      # apply for games run in Valve's Proton)
      defaultRuntime = true;

      # Run WiVRn as a systemd service on startup
      autoStart = true;

      extraPackages = with pkgs; [
        (config.hardware.nvidia.package)
      ];
    };

    hardware.graphics.extraPackages = with pkgs; [monado-vulkan-layers];

    # From https://wiki.nixos.org/wiki/VR#Monado and https://wiki.nixos.org/wiki/VR#WiVRn
    hm.xdg.configFile."openxr/1/active_runtime.json".source = "${pkgs.wivrn}/share/openxr/1/openxr_wivrn.json";
    hm.xdg.configFile."openvr/openvrpaths.vrpath".text = ''
      {
        "config" :
        [
          "${hm-config.xdg.dataHome}/Steam/config"
        ],
        "external_drivers" : null,
        "jsonid" : "vrpathreg",
        "log" :
        [
          "${hm-config.xdg.dataHome}/Steam/logs"
        ],
        "runtime" :
        [
          "${pkgs.opencomposite}/lib/opencomposite"
        ],
        "version" : 1
      }
    '';
  }
```
