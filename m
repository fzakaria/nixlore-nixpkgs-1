From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR crashes
Date: Sun, 16 Jun 2024 21:27:46 +0000
Message-ID: <276835.c2171893291@nixpkgs.nixlore.dev>
In-Reply-To: <276835@nixpkgs.nixlore.dev>
References: <276835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276835#issuecomment-2171893291
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see any errors in there, but here are the full contents of vrcompositor.txt:
```
Sun Jun 16 2024 13:29:45.191405 [Info] - //==============================================================================================
Sun Jun 16 2024 13:29:45.191470 [Info] - ================================================================================================
Sun Jun 16 2024 13:29:45.191497 [Info] - ================================================================================================
Sun Jun 16 2024 13:29:45.191536 [Info] - vrcompositor 2.6.2 startup with PID=114053, config=/home/user/home/.local/share/Steam/config, runtime=/home/user/home/.local/share/Steam/steamapps/common/SteamVR, arch=linux64
Sun Jun 16 2024 13:29:45.191570 [Info] - VR compositor 2.6.2 (v1716600417) Mixed starting up
Sun Jun 16 2024 13:29:45.213711 [Info] - CIPCPipe::ConnectPipe(SteamVR_Namespace) attempting connect to /steamvr/SteamVR_Namespace
Sun Jun 16 2024 13:29:45.213793 [Info] - CSharedResourceNamespaceClient::Init(): received namespace data 114031
Sun Jun 16 2024 13:29:45.213845 [Info] - CIPCPipe::CreatePipe(VR_CompositorPipe_114031) bound to /steamvr/VR_CompositorPipe_114031
Sun Jun 16 2024 13:29:45.215896 [Info] - Set fd limit to: 524288
Sun Jun 16 2024 13:29:45.218018 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/drivers/htc/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:45.218115 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/drivers/lighthouse/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:45.218204 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/drivers/null/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:45.218316 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/drivers/vrlink/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:45.218656 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:45.219347 [Info] - [Settings] Load Json Settings from /home/user/home/.local/share/Steam/config/steamvr.vrsettings
Sun Jun 16 2024 13:29:45.221845 [Info] - Events created
Sun Jun 16 2024 13:29:45.222734 [Info] - Found bad mirror window settings: 
Sun Jun 16 2024 13:29:45.222769 [Info] - Creating CHmdWindowSDL!
Sun Jun 16 2024 13:29:45.222857 [Info] - CHmdWindowSDL: Using X11
Sun Jun 16 2024 13:29:45.260491 [Info] - Instance layers available:
Sun Jun 16 2024 13:29:45.260567 [Info] -  - VK_LAYER_MESA_device_select, version 4206803
Sun Jun 16 2024 13:29:45.260586 [Info] -  - VK_LAYER_AMD_switchable_graphics_64, version 4206861
Sun Jun 16 2024 13:29:45.260601 [Info] -  - VK_LAYER_VALVE_steam_overlay_64, version 4206799
Sun Jun 16 2024 13:29:45.260616 [Info] -  - VK_LAYER_VALVE_steam_overlay_32, version 4206799
Sun Jun 16 2024 13:29:45.260630 [Info] -  - VK_LAYER_VALVE_steam_fossilize_64, version 4206799
Sun Jun 16 2024 13:29:45.260645 [Info] -  - VK_LAYER_VALVE_steam_fossilize_32, version 4206799
Sun Jun 16 2024 13:29:45.260663 [Info] -  - VK_LAYER_AMD_switchable_graphics_32, version 4206861
Sun Jun 16 2024 13:29:45.260677 [Info] -  - VK_LAYER_MESA_device_select, version 4206803
Sun Jun 16 2024 13:29:45.260692 [Info] -  - VK_LAYER_MESA_overlay, version 4206803
Sun Jun 16 2024 13:29:45.260707 [Info] -  - VK_LAYER_INTEL_nullhw, version 4198473
Sun Jun 16 2024 13:29:45.260721 [Info] -  - VK_LAYER_INTEL_nullhw, version 4198473
Sun Jun 16 2024 13:29:45.260740 [Info] -  - VK_LAYER_MESA_overlay, version 4206803
Sun Jun 16 2024 13:29:45.263687 [Info] - Instance extensions available:
Sun Jun 16 2024 13:29:45.263711 [Info] -  - VK_KHR_device_group_creation, version 1
Sun Jun 16 2024 13:29:45.263727 [Info] -  - VK_KHR_display, version 23
Sun Jun 16 2024 13:29:45.263741 [Info] -  - VK_KHR_external_fence_capabilities, version 1
Sun Jun 16 2024 13:29:45.263756 [Info] -  - VK_KHR_external_memory_capabilities, version 1
Sun Jun 16 2024 13:29:45.263771 [Info] -  - VK_KHR_external_semaphore_capabilities, version 1
Sun Jun 16 2024 13:29:45.263791 [Info] -  - VK_KHR_get_display_properties2, version 1
Sun Jun 16 2024 13:29:45.263805 [Info] -  - VK_KHR_get_physical_device_properties2, version 2
Sun Jun 16 2024 13:29:45.263820 [Info] -  - VK_KHR_get_surface_capabilities2, version 1
Sun Jun 16 2024 13:29:45.263834 [Info] -  - VK_KHR_surface, version 25
Sun Jun 16 2024 13:29:45.263849 [Info] -  - VK_KHR_surface_protected_capabilities, version 1
Sun Jun 16 2024 13:29:45.263867 [Info] -  - VK_KHR_wayland_surface, version 6
Sun Jun 16 2024 13:29:45.263882 [Info] -  - VK_KHR_xcb_surface, version 6
Sun Jun 16 2024 13:29:45.263896 [Info] -  - VK_KHR_xlib_surface, version 6
Sun Jun 16 2024 13:29:45.263911 [Info] -  - VK_EXT_acquire_drm_display, version 1
Sun Jun 16 2024 13:29:45.263925 [Info] -  - VK_EXT_acquire_xlib_display, version 1
Sun Jun 16 2024 13:29:45.263940 [Info] -  - VK_EXT_debug_report, version 10
Sun Jun 16 2024 13:29:45.263954 [Info] -  - VK_EXT_debug_utils, version 2
Sun Jun 16 2024 13:29:45.263979 [Info] -  - VK_EXT_direct_mode_display, version 1
Sun Jun 16 2024 13:29:45.263994 [Info] -  - VK_EXT_display_surface_counter, version 1
Sun Jun 16 2024 13:29:45.264009 [Info] -  - VK_EXT_surface_maintenance1, version 1
Sun Jun 16 2024 13:29:45.264024 [Info] -  - VK_EXT_swapchain_colorspace, version 4
Sun Jun 16 2024 13:29:45.264039 [Info] -  - VK_KHR_portability_enumeration, version 1
Sun Jun 16 2024 13:29:45.264053 [Info] -  - VK_LUNARG_direct_driver_loading, version 1
Sun Jun 16 2024 13:29:45.264074 [Info] - SDL version: 2.30.3
Sun Jun 16 2024 13:29:45.264092 [Info] - Direct mode features: present
Sun Jun 16 2024 13:29:45.264106 [Info] - Requesting 10 instance extensions:
Sun Jun 16 2024 13:29:45.264121 [Info] -  - VK_KHR_surface
Sun Jun 16 2024 13:29:45.264138 [Info] -  - VK_KHR_xlib_surface
Sun Jun 16 2024 13:29:45.264153 [Info] -  - VK_KHR_display
Sun Jun 16 2024 13:29:45.264167 [Info] -  - VK_EXT_direct_mode_display
Sun Jun 16 2024 13:29:45.264182 [Info] -  - VK_EXT_display_surface_counter
Sun Jun 16 2024 13:29:45.264201 [Info] -  - VK_KHR_external_memory_capabilities
Sun Jun 16 2024 13:29:45.264216 [Info] -  - VK_KHR_external_semaphore_capabilities
Sun Jun 16 2024 13:29:45.264230 [Info] -  - VK_KHR_get_physical_device_properties2
Sun Jun 16 2024 13:29:45.264244 [Info] -  - VK_EXT_debug_utils
Sun Jun 16 2024 13:29:45.264259 [Info] -  - VK_EXT_acquire_xlib_display
Sun Jun 16 2024 13:29:45.305957 [Info] - HMD deviceUUID is b00000000
Sun Jun 16 2024 13:29:45.306043 [Info] - Looking for direct display through RandR
Sun Jun 16 2024 13:29:45.306099 [Info] -  - Root 0x560
Sun Jun 16 2024 13:29:45.322419 [Info] -    - Output 0x53 - 41 modes, 1 preferred
Sun Jun 16 2024 13:29:45.322480 [Info] -      - Mode 0 0x58 1920x1080 (looking for 2160x1200)
Sun Jun 16 2024 13:29:45.322549 [Info] -    - Output 0x54 - 41 modes, 1 preferred
Sun Jun 16 2024 13:29:45.322578 [Info] -      - Mode 0 0x58 1920x1080 (looking for 2160x1200)
Sun Jun 16 2024 13:29:45.322615 [Info] -    - Output 0x55 - 15 modes, 1 preferred
Sun Jun 16 2024 13:29:45.322639 [Info] -      - Mode 0 0x641 2160x1200 (looking for 2160x1200)
Sun Jun 16 2024 13:29:45.322654 [Info] -        - Found matching output 85
Sun Jun 16 2024 13:29:45.322672 [Info] - Found candidate direct display as RandR output 0x55
Sun Jun 16 2024 13:29:45.370251 [Info] - Tried to find direct display through RandR: 0x559202d9caa0
Sun Jun 16 2024 13:29:45.370327 [Info] - Trying to match desired rate of 90.000000Hz.
Sun Jun 16 2024 13:29:45.370346 [Info] - 15 modes on display:
Sun Jun 16 2024 13:29:45.370391 [Info] -  - 0: 2160x1200@90.000008Hz
Sun Jun 16 2024 13:29:45.370410 [Info] -  - 1: 1920x1200@90.000008Hz
Sun Jun 16 2024 13:29:45.370427 [Info] -  - 2: 1920x1080@90.000008Hz
Sun Jun 16 2024 13:29:45.370445 [Info] -  - 3: 1600x1200@90.000008Hz
Sun Jun 16 2024 13:29:45.370462 [Info] -  - 4: 1680x1050@90.000008Hz
Sun Jun 16 2024 13:29:45.370479 [Info] -  - 5: 1280x1024@90.000008Hz
Sun Jun 16 2024 13:29:45.370497 [Info] -  - 6: 1440x900@90.000008Hz
Sun Jun 16 2024 13:29:45.370519 [Info] -  - 7: 1280x800@90.000008Hz
Sun Jun 16 2024 13:29:45.370536 [Info] -  - 8: 1280x720@90.000008Hz
Sun Jun 16 2024 13:29:45.370554 [Info] -  - 9: 1024x768@90.000008Hz
Sun Jun 16 2024 13:29:45.370571 [Info] -  - 10: 800x600@90.000008Hz
Sun Jun 16 2024 13:29:45.370588 [Info] -  - 11: 720x480@60.000004Hz
Sun Jun 16 2024 13:29:45.370606 [Info] -  - 12: 720x480@60.000004Hz
Sun Jun 16 2024 13:29:45.370623 [Info] -  - 13: 640x480@60.000004Hz
Sun Jun 16 2024 13:29:45.370640 [Info] -  - 14: 640x480@60.000004Hz
Sun Jun 16 2024 13:29:45.370662 [Info] - Selected mode 0.
Sun Jun 16 2024 13:29:45.402298 [Info] - Acquired xlib display!
Sun Jun 16 2024 13:29:45.402372 [Info] - Direct mode surface: 0x559202a611a0
Sun Jun 16 2024 13:29:45.402418 [Info] - Requesting 18 device extensions:
Sun Jun 16 2024 13:29:45.402447 [Info] -  - VK_EXT_custom_border_color
Sun Jun 16 2024 13:29:45.402475 [Info] -  - VK_EXT_extended_dynamic_state
Sun Jun 16 2024 13:29:45.402503 [Info] -  - VK_EXT_host_query_reset
Sun Jun 16 2024 13:29:45.402541 [Info] -  - VK_KHR_create_renderpass2
Sun Jun 16 2024 13:29:45.402569 [Info] -  - VK_KHR_dedicated_allocation
Sun Jun 16 2024 13:29:45.402597 [Info] -  - VK_KHR_external_memory
Sun Jun 16 2024 13:29:45.402624 [Info] -  - VK_KHR_external_memory_fd
Sun Jun 16 2024 13:29:45.402652 [Info] -  - VK_KHR_external_semaphore
Sun Jun 16 2024 13:29:45.402680 [Info] -  - VK_KHR_external_semaphore_fd
Sun Jun 16 2024 13:29:45.402707 [Info] -  - VK_KHR_get_memory_requirements2
Sun Jun 16 2024 13:29:45.402741 [Info] -  - VK_KHR_image_format_list
Sun Jun 16 2024 13:29:45.402769 [Info] -  - VK_KHR_maintenance1
Sun Jun 16 2024 13:29:45.402796 [Info] -  - VK_KHR_sampler_ycbcr_conversion
Sun Jun 16 2024 13:29:45.402824 [Info] -  - VK_KHR_swapchain
Sun Jun 16 2024 13:29:45.402852 [Info] -  - VK_KHR_swapchain_mutable_format
Sun Jun 16 2024 13:29:45.402879 [Info] -  - VK_KHR_timeline_semaphore
Sun Jun 16 2024 13:29:45.402907 [Info] -  - VK_KHR_external_memory_fd
Sun Jun 16 2024 13:29:45.402934 [Info] -  - VK_KHR_external_semaphore_fd
Sun Jun 16 2024 13:29:45.402989 [Info] - Global priority query enabled: 1
Sun Jun 16 2024 13:29:45.403017 [Info] - Async support disabled by user setting
Sun Jun 16 2024 13:29:45.410150 [Info] - m_pVkInstance : 0x559202a63480
Sun Jun 16 2024 13:29:45.410195 [Info] - m_pVkPhysicalDevice : 0x559202db2a40
Sun Jun 16 2024 13:29:45.410211 [Info] - m_pVkDevice : 0x559202deeb50
Sun Jun 16 2024 13:29:45.410226 [Info] - m_pVkGraphicsQueue : 0x559202e0ef70
Sun Jun 16 2024 13:29:45.410240 [Info] - m_pVkComputeQueue : 0x559202e6ff80
Sun Jun 16 2024 13:29:45.410273 [Info] - HMD swapchain mode:1 count:3
Sun Jun 16 2024 13:29:45.422150 [Info] - Direct mode: enabled
Sun Jun 16 2024 13:29:45.423085 [Info] - Mirror swapchain mode:0 count:3
Sun Jun 16 2024 13:29:45.434234 [Info] - CGraphicsDevice Init...
Sun Jun 16 2024 13:29:45.434721 [Info] - Headset is using direct mode
Sun Jun 16 2024 13:29:45.434741 [Info] - Initializing timing resources
Sun Jun 16 2024 13:29:45.434809 [Info] - Using Vulkan Renderer
Sun Jun 16 2024 13:29:45.434849 [Info] - Initializing CVulkanVRRenderer
Sun Jun 16 2024 13:29:45.434887 [Info] - Debug markers: disabled, missing extension support. Is the Renderdoc layer enabled?
Sun Jun 16 2024 13:29:45.459508 [Info] - Initialized Vulkan transfer ring buffer, mapped at offset 0x0x7f32b0000000.
Sun Jun 16 2024 13:29:45.460134 [Info] - Updated HMD Prop_DisplayFrequency_Float to 90.000000
Sun Jun 16 2024 13:29:45.460166 [Info] - ****************************************** Begin GPU speed ******************************************
Sun Jun 16 2024 13:29:45.460197 [Info] - GPU Vendor: "AMD Radeon RX 6600" GPU Driver: "8388899"
Sun Jun 16 2024 13:29:45.460616 [Info] - Initializing CVulkanVRRenderer
Sun Jun 16 2024 13:29:45.460661 [Info] - Debug markers: disabled, missing extension support. Is the Renderdoc layer enabled?
Sun Jun 16 2024 13:29:45.483929 [Info] - Initialized Vulkan transfer ring buffer, mapped at offset 0x0x7f32a0000000.
Sun Jun 16 2024 13:29:45.549736 [Info] - MeasureGpuMegaPixelsPerSecond(0): Returning 729 MP/sec. Total CPU time 0.09 seconds.
Sun Jun 16 2024 13:29:45.550956 [Info] - GPU speed from average of 6 median samples: 729
Sun Jun 16 2024 13:29:45.551404 [Info] - ******************************************* End GPU speed *******************************************
Sun Jun 16 2024 13:29:45.555415 [Info] - HMD driver recommended: 1512x1680 90.0Hz HiddenArea(19.10%) = 369 MP/sec
Sun Jun 16 2024 13:29:45.555435 [Info] - Raw ideal render target scale = 1.97
Sun Jun 16 2024 13:29:45.555456 [Info] - Clamping render target scale to 1.5x on each axis.
Sun Jun 16 2024 13:29:45.555626 [Info] - New result of GetRecommendedRenderTargetSize for current app: 1852x2056
Sun Jun 16 2024 13:29:45.555646 [Info] - Creating samplers
Sun Jun 16 2024 13:29:45.555672 [Info] - Creating util resources
Sun Jun 16 2024 13:29:45.556059 [Info] - Creating constant buffers
Sun Jun 16 2024 13:29:45.557393 [Info] - Creating systemlayer textures (w=2120,h=2356)
Sun Jun 16 2024 13:29:45.557601 [Info] - Creating/Updating distortion surfaces (mesh resolution 49)
Sun Jun 16 2024 13:29:45.603530 [Info] - Warp mesh (left eye) covers 82.15% of its viewport (shrink wrap saved 2.01%)
Sun Jun 16 2024 13:29:45.648117 [Info] - Warp mesh (right eye) covers 82.28% of its viewport (shrink wrap saved 1.94%)
Sun Jun 16 2024 13:29:48.667008 [Info] - //==============================================================================================
Sun Jun 16 2024 13:29:48.667056 [Info] - ================================================================================================
Sun Jun 16 2024 13:29:48.667085 [Info] - ================================================================================================
Sun Jun 16 2024 13:29:48.667109 [Info] - vrcompositor 2.6.2 startup with PID=114188, config=/home/user/home/.local/share/Steam/config, runtime=/home/user/home/.local/share/Steam/steamapps/common/SteamVR, arch=linux64
Sun Jun 16 2024 13:29:48.667125 [Info] - VR compositor 2.6.2 (v1716600417) Mixed starting up
Sun Jun 16 2024 13:29:48.684259 [Info] - CIPCPipe::ConnectPipe(SteamVR_Namespace) attempting connect to /steamvr/SteamVR_Namespace
Sun Jun 16 2024 13:29:48.684315 [Info] - CSharedResourceNamespaceClient::Init(): received namespace data 114031
Sun Jun 16 2024 13:29:48.684348 [Info] - CIPCPipe::CreatePipe(VR_CompositorPipe_114031) bound to /steamvr/VR_CompositorPipe_114031
Sun Jun 16 2024 13:29:48.685981 [Info] - Set fd limit to: 524288
Sun Jun 16 2024 13:29:48.687329 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/drivers/htc/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:48.687398 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/drivers/lighthouse/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:48.687446 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/drivers/null/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:48.687518 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/drivers/vrlink/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:48.687708 [Info] - [Settings] Load Default Json Settings from /home/user/home/.local/share/Steam/steamapps/common/SteamVR/resources/settings/default.vrsettings
Sun Jun 16 2024 13:29:48.688088 [Info] - [Settings] Load Json Settings from /home/user/home/.local/share/Steam/config/steamvr.vrsettings
Sun Jun 16 2024 13:29:48.689553 [Info] - Events created
Sun Jun 16 2024 13:29:48.690123 [Info] - Found bad mirror window settings: 
Sun Jun 16 2024 13:29:48.690145 [Info] - Creating CHmdWindowSDL!
Sun Jun 16 2024 13:29:48.690194 [Info] - CHmdWindowSDL: Using X11
Sun Jun 16 2024 13:29:48.726985 [Info] - Instance layers available:
Sun Jun 16 2024 13:29:48.727029 [Info] -  - VK_LAYER_MESA_device_select, version 4206803
Sun Jun 16 2024 13:29:48.727045 [Info] -  - VK_LAYER_AMD_switchable_graphics_64, version 4206861
Sun Jun 16 2024 13:29:48.727073 [Info] -  - VK_LAYER_VALVE_steam_overlay_64, version 4206799
Sun Jun 16 2024 13:29:48.727090 [Info] -  - VK_LAYER_VALVE_steam_overlay_32, version 4206799
Sun Jun 16 2024 13:29:48.727105 [Info] -  - VK_LAYER_VALVE_steam_fossilize_64, version 4206799
Sun Jun 16 2024 13:29:48.727119 [Info] -  - VK_LAYER_VALVE_steam_fossilize_32, version 4206799
Sun Jun 16 2024 13:29:48.727134 [Info] -  - VK_LAYER_AMD_switchable_graphics_32, version 4206861
Sun Jun 16 2024 13:29:48.727148 [Info] -  - VK_LAYER_MESA_device_select, version 4206803
Sun Jun 16 2024 13:29:48.727169 [Info] -  - VK_LAYER_MESA_overlay, version 4206803
Sun Jun 16 2024 13:29:48.727183 [Info] -  - VK_LAYER_INTEL_nullhw, version 4198473
Sun Jun 16 2024 13:29:48.727198 [Info] -  - VK_LAYER_INTEL_nullhw, version 4198473
Sun Jun 16 2024 13:29:48.727212 [Info] -  - VK_LAYER_MESA_overlay, version 4206803
Sun Jun 16 2024 13:29:48.730088 [Info] - Instance extensions available:
Sun Jun 16 2024 13:29:48.730113 [Info] -  - VK_KHR_device_group_creation, version 1
Sun Jun 16 2024 13:29:48.730134 [Info] -  - VK_KHR_display, version 23
Sun Jun 16 2024 13:29:48.730149 [Info] -  - VK_KHR_external_fence_capabilities, version 1
Sun Jun 16 2024 13:29:48.730163 [Info] -  - VK_KHR_external_memory_capabilities, version 1
Sun Jun 16 2024 13:29:48.730178 [Info] -  - VK_KHR_external_semaphore_capabilities, version 1
Sun Jun 16 2024 13:29:48.730193 [Info] -  - VK_KHR_get_display_properties2, version 1
Sun Jun 16 2024 13:29:48.730207 [Info] -  - VK_KHR_get_physical_device_properties2, version 2
Sun Jun 16 2024 13:29:48.730226 [Info] -  - VK_KHR_get_surface_capabilities2, version 1
Sun Jun 16 2024 13:29:48.730240 [Info] -  - VK_KHR_surface, version 25
Sun Jun 16 2024 13:29:48.730255 [Info] -  - VK_KHR_surface_protected_capabilities, version 1
Sun Jun 16 2024 13:29:48.730270 [Info] -  - VK_KHR_wayland_surface, version 6
Sun Jun 16 2024 13:29:48.730284 [Info] -  - VK_KHR_xcb_surface, version 6
Sun Jun 16 2024 13:29:48.730299 [Info] -  - VK_KHR_xlib_surface, version 6
Sun Jun 16 2024 13:29:48.730317 [Info] -  - VK_EXT_acquire_drm_display, version 1
Sun Jun 16 2024 13:29:48.730332 [Info] -  - VK_EXT_acquire_xlib_display, version 1
Sun Jun 16 2024 13:29:48.730346 [Info] -  - VK_EXT_debug_report, version 10
Sun Jun 16 2024 13:29:48.730361 [Info] -  - VK_EXT_debug_utils, version 2
Sun Jun 16 2024 13:29:48.730376 [Info] -  - VK_EXT_direct_mode_display, version 1
Sun Jun 16 2024 13:29:48.730391 [Info] -  - VK_EXT_display_surface_counter, version 1
Sun Jun 16 2024 13:29:48.730410 [Info] -  - VK_EXT_surface_maintenance1, version 1
Sun Jun 16 2024 13:29:48.730427 [Info] -  - VK_EXT_swapchain_colorspace, version 4
Sun Jun 16 2024 13:29:48.730442 [Info] -  - VK_KHR_portability_enumeration, version 1
Sun Jun 16 2024 13:29:48.730456 [Info] -  - VK_LUNARG_direct_driver_loading, version 1
Sun Jun 16 2024 13:29:48.730473 [Info] - SDL version: 2.30.3
Sun Jun 16 2024 13:29:48.730491 [Info] - Direct mode features: present
Sun Jun 16 2024 13:29:48.730506 [Info] - Requesting 10 instance extensions:
Sun Jun 16 2024 13:29:48.730525 [Info] -  - VK_KHR_surface
Sun Jun 16 2024 13:29:48.730539 [Info] -  - VK_KHR_xlib_surface
Sun Jun 16 2024 13:29:48.730554 [Info] -  - VK_KHR_display
Sun Jun 16 2024 13:29:48.730569 [Info] -  - VK_EXT_direct_mode_display
Sun Jun 16 2024 13:29:48.730583 [Info] -  - VK_EXT_display_surface_counter
Sun Jun 16 2024 13:29:48.730598 [Info] -  - VK_KHR_external_memory_capabilities
Sun Jun 16 2024 13:29:48.730613 [Info] -  - VK_KHR_external_semaphore_capabilities
Sun Jun 16 2024 13:29:48.730631 [Info] -  - VK_KHR_get_physical_device_properties2
Sun Jun 16 2024 13:29:48.730646 [Info] -  - VK_EXT_debug_utils
Sun Jun 16 2024 13:29:48.730660 [Info] -  - VK_EXT_acquire_xlib_display
Sun Jun 16 2024 13:29:48.770645 [Info] - HMD deviceUUID is b00000000
Sun Jun 16 2024 13:29:48.770684 [Info] - Looking for direct display through RandR
Sun Jun 16 2024 13:29:48.770708 [Info] -  - Root 0x560
Sun Jun 16 2024 13:29:48.787911 [Info] -    - Output 0x53 - 41 modes, 1 preferred
Sun Jun 16 2024 13:29:48.787948 [Info] -      - Mode 0 0x58 1920x1080 (looking for 2160x1200)
Sun Jun 16 2024 13:29:48.787996 [Info] -    - Output 0x54 - 41 modes, 1 preferred
Sun Jun 16 2024 13:29:48.788012 [Info] -      - Mode 0 0x58 1920x1080 (looking for 2160x1200)
Sun Jun 16 2024 13:29:48.788049 [Info] -    - Output 0x55 - 15 modes, 1 preferred
Sun Jun 16 2024 13:29:48.788065 [Info] -      - Mode 0 0x641 2160x1200 (looking for 2160x1200)
Sun Jun 16 2024 13:29:48.788080 [Info] -        - Found matching output 85
Sun Jun 16 2024 13:29:48.788104 [Info] - Found candidate direct display as RandR output 0x55
Sun Jun 16 2024 13:29:48.837450 [Info] - Tried to find direct display through RandR: 0x55752d159fe0
Sun Jun 16 2024 13:29:48.837508 [Info] - Trying to match desired rate of 90.000000Hz.
Sun Jun 16 2024 13:29:48.837527 [Info] - 15 modes on display:
Sun Jun 16 2024 13:29:48.837560 [Info] -  - 0: 2160x1200@90.000008Hz
Sun Jun 16 2024 13:29:48.837579 [Info] -  - 1: 1920x1200@90.000008Hz
Sun Jun 16 2024 13:29:48.837596 [Info] -  - 2: 1920x1080@90.000008Hz
Sun Jun 16 2024 13:29:48.837623 [Info] -  - 3: 1600x1200@90.000008Hz
Sun Jun 16 2024 13:29:48.837641 [Info] -  - 4: 1680x1050@90.000008Hz
Sun Jun 16 2024 13:29:48.837658 [Info] -  - 5: 1280x1024@90.000008Hz
Sun Jun 16 2024 13:29:48.837676 [Info] -  - 6: 1440x900@90.000008Hz
Sun Jun 16 2024 13:29:48.837693 [Info] -  - 7: 1280x800@90.000008Hz
Sun Jun 16 2024 13:29:48.837710 [Info] -  - 8: 1280x720@90.000008Hz
Sun Jun 16 2024 13:29:48.837728 [Info] -  - 9: 1024x768@90.000008Hz
Sun Jun 16 2024 13:29:48.837750 [Info] -  - 10: 800x600@90.000008Hz
Sun Jun 16 2024 13:29:48.837767 [Info] -  - 11: 720x480@60.000004Hz
Sun Jun 16 2024 13:29:48.837785 [Info] -  - 12: 720x480@60.000004Hz
Sun Jun 16 2024 13:29:48.837802 [Info] -  - 13: 640x480@60.000004Hz
Sun Jun 16 2024 13:29:48.837820 [Info] -  - 14: 640x480@60.000004Hz
Sun Jun 16 2024 13:29:48.837837 [Info] - Selected mode 0.
Sun Jun 16 2024 13:29:48.871396 [Info] - Acquired xlib display!
Sun Jun 16 2024 13:29:48.871464 [Info] - Direct mode surface: 0x55752ce1e1b0
Sun Jun 16 2024 13:29:48.871520 [Info] - Requesting 18 device extensions:
Sun Jun 16 2024 13:29:48.871549 [Info] -  - VK_EXT_custom_border_color
Sun Jun 16 2024 13:29:48.871577 [Info] -  - VK_EXT_extended_dynamic_state
Sun Jun 16 2024 13:29:48.871606 [Info] -  - VK_EXT_host_query_reset
Sun Jun 16 2024 13:29:48.871633 [Info] -  - VK_KHR_create_renderpass2
Sun Jun 16 2024 13:29:48.871661 [Info] -  - VK_KHR_dedicated_allocation
Sun Jun 16 2024 13:29:48.871689 [Info] -  - VK_KHR_external_memory
Sun Jun 16 2024 13:29:48.871724 [Info] -  - VK_KHR_external_memory_fd
Sun Jun 16 2024 13:29:48.871752 [Info] -  - VK_KHR_external_semaphore
Sun Jun 16 2024 13:29:48.871780 [Info] -  - VK_KHR_external_semaphore_fd
Sun Jun 16 2024 13:29:48.871808 [Info] -  - VK_KHR_get_memory_requirements2
Sun Jun 16 2024 13:29:48.871835 [Info] -  - VK_KHR_image_format_list
Sun Jun 16 2024 13:29:48.871863 [Info] -  - VK_KHR_maintenance1
Sun Jun 16 2024 13:29:48.871891 [Info] -  - VK_KHR_sampler_ycbcr_conversion
Sun Jun 16 2024 13:29:48.871926 [Info] -  - VK_KHR_swapchain
Sun Jun 16 2024 13:29:48.871954 [Info] -  - VK_KHR_swapchain_mutable_format
Sun Jun 16 2024 13:29:48.871997 [Info] -  - VK_KHR_timeline_semaphore
Sun Jun 16 2024 13:29:48.872025 [Info] -  - VK_KHR_external_memory_fd
Sun Jun 16 2024 13:29:48.872053 [Info] -  - VK_KHR_external_semaphore_fd
Sun Jun 16 2024 13:29:48.872084 [Info] - Global priority query enabled: 1
Sun Jun 16 2024 13:29:48.872112 [Info] - Async support disabled by user setting
Sun Jun 16 2024 13:29:48.880442 [Info] - m_pVkInstance : 0x55752ce1f690
Sun Jun 16 2024 13:29:48.880506 [Info] - m_pVkPhysicalDevice : 0x55752d167490
Sun Jun 16 2024 13:29:48.880531 [Info] - m_pVkDevice : 0x55752d1ac120
Sun Jun 16 2024 13:29:48.880553 [Info] - m_pVkGraphicsQueue : 0x55752d1cc540
Sun Jun 16 2024 13:29:48.880576 [Info] - m_pVkComputeQueue : 0x55752d22d550
Sun Jun 16 2024 13:29:48.880608 [Info] - HMD swapchain mode:1 count:3
Sun Jun 16 2024 13:29:48.896157 [Info] - Direct mode: enabled
Sun Jun 16 2024 13:29:48.897073 [Info] - Mirror swapchain mode:0 count:3
Sun Jun 16 2024 13:29:48.898712 [Info] - CGraphicsDevice Init...
Sun Jun 16 2024 13:29:48.899294 [Info] - Headset is using direct mode
Sun Jun 16 2024 13:29:48.899317 [Info] - Initializing timing resources
Sun Jun 16 2024 13:29:48.899376 [Info] - Using Vulkan Renderer
Sun Jun 16 2024 13:29:48.899403 [Info] - Initializing CVulkanVRRenderer
Sun Jun 16 2024 13:29:48.899436 [Info] - Debug markers: disabled, missing extension support. Is the Renderdoc layer enabled?
Sun Jun 16 2024 13:29:48.922330 [Info] - Initialized Vulkan transfer ring buffer, mapped at offset 0x0x7f0688000000.
Sun Jun 16 2024 13:29:48.922906 [Info] - Updated HMD Prop_DisplayFrequency_Float to 90.000000
Sun Jun 16 2024 13:29:48.922939 [Info] - ****************************************** Begin GPU speed ******************************************
Sun Jun 16 2024 13:29:48.922955 [Info] - GPU Vendor: "AMD Radeon RX 6600" GPU Driver: "8388899"
Sun Jun 16 2024 13:29:48.923371 [Info] - Initializing CVulkanVRRenderer
Sun Jun 16 2024 13:29:48.923429 [Info] - Debug markers: disabled, missing extension support. Is the Renderdoc layer enabled?
Sun Jun 16 2024 13:29:48.947365 [Info] - Initialized Vulkan transfer ring buffer, mapped at offset 0x0x7f0678000000.
Sun Jun 16 2024 13:29:49.013835 [Info] - MeasureGpuMegaPixelsPerSecond(0): Returning 728 MP/sec. Total CPU time 0.09 seconds.
Sun Jun 16 2024 13:29:49.014729 [Info] - GPU speed from average of 6 median samples: 729
Sun Jun 16 2024 13:29:49.015238 [Info] - ******************************************* End GPU speed *******************************************
Sun Jun 16 2024 13:29:49.019951 [Info] - HMD driver recommended: 1512x1680 90.0Hz HiddenArea(19.10%) = 369 MP/sec
Sun Jun 16 2024 13:29:49.019985 [Info] - Raw ideal render target scale = 1.97
Sun Jun 16 2024 13:29:49.020021 [Info] - Clamping render target scale to 1.5x on each axis.
Sun Jun 16 2024 13:29:49.020154 [Info] - New result of GetRecommendedRenderTargetSize for current app: 1852x2056
Sun Jun 16 2024 13:29:49.020188 [Info] - Creating samplers
Sun Jun 16 2024 13:29:49.020216 [Info] - Creating util resources
Sun Jun 16 2024 13:29:49.020635 [Info] - Creating constant buffers
Sun Jun 16 2024 13:29:49.022010 [Info] - Creating systemlayer textures (w=2120,h=2356)
Sun Jun 16 2024 13:29:49.022197 [Info] - Creating/Updating distortion surfaces (mesh resolution 49)
Sun Jun 16 2024 13:29:49.077587 [Info] - Warp mesh (left eye) covers 82.15% of its viewport (shrink wrap saved 2.01%)
Sun Jun 16 2024 13:29:49.140141 [Info] - Warp mesh (right eye) covers 82.28% of its viewport (shrink wrap saved 1.94%)
```
