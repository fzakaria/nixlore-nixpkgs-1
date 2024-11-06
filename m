From: "dtgoitia" <dtgoitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `popcorntime` fails on start
Date: Wed, 06 Nov 2024 20:47:43 +0000
Message-ID: <354081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354081
X-GitHub-Login: dtgoitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `popcorntime` package is installed without errors. Executing it fails with the following error:

Error
```
Gtk-Message: 20:21:46.466: Failed to load module "xapp-gtk3-module"
Gtk-Message: 20:21:46.492: Failed to load module "canberra-gtk-module"
Gtk-Message: 20:21:46.493: Failed to load module "canberra-gtk-module"
[188588:188588:1106/202146.519863:ERROR:policy_logger.cc(157)] :components/enterprise/browser/controller/chrome_browser_cloud_management_controller.cc(161) Cloud management controller initialization aborted as CBCM is not enabled. Please use the `--enable-chrome-browser-cloud-management` command line flag to enable it if you are not using the official Google Chrome build.
[1106/202146.547109:ERROR:process_memory_range.cc(75)] read out of range
[188620:188620:1106/202146.575551:ERROR:angle_platform_impl.cc(44)] Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[188620:188620:1106/202146.575602:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[188620:188620:1106/202146.575607:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[188620:188620:1106/202146.575753:ERROR:angle_platform_impl.cc(44)] Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[188620:188620:1106/202146.575765:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[188620:188620:1106/202146.575769:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[188620:188620:1106/202146.575773:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[188620:188620:1106/202146.575781:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[188620:188620:1106/202146.576802:ERROR:angle_platform_impl.cc(44)] Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[188620:188620:1106/202146.576818:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[188620:188620:1106/202146.576822:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[188620:188620:1106/202146.576928:ERROR:angle_platform_impl.cc(44)] Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[188620:188620:1106/202146.576939:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[188620:188620:1106/202146.576942:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[188620:188620:1106/202146.576946:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[188620:188620:1106/202146.576949:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[188620:188620:1106/202146.578238:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[188648:188648:1106/202146.659114:ERROR:angle_platform_impl.cc(44)] Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[188648:188648:1106/202146.659166:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[188648:188648:1106/202146.659171:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[188648:188648:1106/202146.659338:ERROR:angle_platform_impl.cc(44)] Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[188648:188648:1106/202146.659357:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[188648:188648:1106/202146.659361:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[188648:188648:1106/202146.659365:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[188648:188648:1106/202146.659373:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[188648:188648:1106/202146.660622:ERROR:angle_platform_impl.cc(44)] Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[188648:188648:1106/202146.660640:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[188648:188648:1106/202146.660644:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[188648:188648:1106/202146.660731:ERROR:angle_platform_impl.cc(44)] Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1070 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[188648:188648:1106/202146.660740:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[188648:188648:1106/202146.660743:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[188648:188648:1106/202146.660747:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[188648:188648:1106/202146.660750:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[188648:188648:1106/202146.661979:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[188649:188665:1106/202146.814026:ERROR:command_buffer_proxy_impl.cc(131)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[188588:188588:1106/202146.814095:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.ScreenSaver.GetActive: object_path= /org/freedesktop/ScreenSaver: org.freedesktop.DBus.Error.NotSupported: This method is not part of the idle inhibition specification: https://specifications.freedesktop.org/idle-inhibit-spec/latest/
[188664:188694:1106/202146.820658:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x768f09bc1653 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bc1652)
#1 0x768f09b1fc14 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1fc13)
#2 0x768f09b1faed (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1faec)
#3 0x768f09b09ea0 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09e9f)
#4 0x768f09b09efe (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09efd)
#5 0x768f09b09c87 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09c86)
#6 0x768f0b18619a (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8186199)
#7 0x768f0b1754a6 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x81754a5)
#8 0x768f0b23a720 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823a71f)
#9 0x768f0b23c1fa (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823c1f9)
#10 0x768f0b245c25 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245c24)
#11 0x768f0b245b0c (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245b0b)
#12 0x768f0f7a507d (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc7a507c)
#13 0x768f0f76cbfc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc76cbfb)
#14 0x768f0f740666 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc740665)
#15 0x768f0f74fbf3 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74fbf2)
#16 0x768f0f74ee66 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74ee65)
#17 0x768f0549c3ab (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x249c3aa)
#18 0x768f09ba8d29 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba8d28)
#19 0x768f09b6b49f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b6b49e)
#20 0x768f09b82845 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82844)
#21 0x768f09b822c2 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b822c1)
#22 0x768f09b82c95 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82c94)
#23 0x768f09be49bc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6be49bb)
#24 0x768f09b83027 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b83026)
#25 0x768f09b4d66f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b4d66e)
#26 0x768f09ba3eb8 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba3eb7)
#27 0x768f09ba4009 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba4008)
#28 0x768f09bb659f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bb659e)
#29 0x768f02e97d02 start_thread
Task trace:
#0 0x768f0f75069b (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc75069a)
#1 0x768f0a2b7958 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x72b7957)
Crash keys:
  "gpu-gl-context-is-virtual" = "0"
  "gpu-url-chunk-chrome" = "chrome://gpu/RenderThreadImpl::CreateOffscreenContext/RenderWorker"
  "gr-context-type" = "None"
  "variations" = "f38ef081-ca7d8d80,9481ce98-3d47f4f4,70678518-83ffdacd,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-ee3d6169,a41a7188-b184655b,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "egl-display-type" = "angle:SwANGLE"
  "gpu-gl-renderer" = "ANGLE (Google, Vulkan 1.3.0 (SwiftShader Device (Subzero) (0x0000C0DE)), SwiftShader driver-5.0.0)"
  "gpu-gl-vendor" = "Google Inc. (Google)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "5.0.0"
  "gpu_count" = "0"
  "gpu-devid" = "0xffff"
  "gpu-venid" = "0xffff"
  "reentry_guard_tls_slot" = "unused"
  "switch-14" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-13" = "--no-sandbox"
  "switch-12" = "--enable-node-worker"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=3,i,8506984141592606806,1490836874607005784"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorn"
  "switch-4" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=188590"
  "switch-1" = "--no-sandbox"
  "num-switches" = "16"
  "osarch" = "x86_64"
  "pid" = "188664"
  "ptype" = "gpu-process"

[1106/202146.832624:ERROR:process_memory_range.cc(75)] read out of range
[188588:188588:1106/202147.459548:ERROR:gpu_process_host.cc(1006)] GPU process exited unexpectedly: exit_code=133
[188723:188746:1106/202147.580191:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x73df031c1653 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bc1652)
#1 0x73df0311fc14 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1fc13)
#2 0x73df0311faed (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1faec)
#3 0x73df03109ea0 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09e9f)
#4 0x73df03109efe (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09efd)
#5 0x73df03109c87 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09c86)
#6 0x73df0478619a (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8186199)
#7 0x73df047754a6 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x81754a5)
#8 0x73df0483a720 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823a71f)
#9 0x73df0483c1fa (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823c1f9)
#10 0x73df04845c25 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245c24)
#11 0x73df04845b0c (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245b0b)
#12 0x73df08da507d (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc7a507c)
#13 0x73df08d6cbfc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc76cbfb)
#14 0x73df08d40666 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc740665)
#15 0x73df08d4fbf3 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74fbf2)
#16 0x73df08d4ee66 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74ee65)
#17 0x73defea9c3ab (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x249c3aa)
#18 0x73df031a8d29 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba8d28)
#19 0x73df0316b49f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b6b49e)
#20 0x73df03182845 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82844)
#21 0x73df031822c2 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b822c1)
#22 0x73df03182c95 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82c94)
#23 0x73df031e49bc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6be49bb)
#24 0x73df03183027 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b83026)
#25 0x73df0314d66f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b4d66e)
#26 0x73df031a3eb8 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba3eb7)
#27 0x73df031a4009 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba4008)
#28 0x73df031b659f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bb659e)
#29 0x73defc497d02 start_thread
Task trace:
#0 0x73df08d5069b (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc75069a)
#1 0x73df038b7958 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x72b7957)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,9481ce98-3d47f4f4,70678518-83ffdacd,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-ee3d6169,a41a7188-b184655b,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "egl-display-type" = "angle:SwANGLE"
  "gpu-gl-renderer" = "ANGLE (Google, Vulkan 1.3.0 (SwiftShader Device (Subzero) (0x0000C0DE)), SwiftShader driver-5.0.0)"
  "gpu-gl-vendor" = "Google Inc. (Google)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "5.0.0"
  "gpu_count" = "0"
  "gpu-devid" = "0xffff"
  "gpu-venid" = "0xffff"
  "reentry_guard_tls_slot" = "unused"
  "switch-14" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-13" = "--no-sandbox"
  "switch-12" = "--enable-node-worker"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=3,i,8506984141592606806,1490836874607005784"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorn"
  "switch-4" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=188590"
  "switch-1" = "--no-sandbox"
  "num-switches" = "16"
  "osarch" = "x86_64"
  "pid" = "188723"
  "ptype" = "gpu-process"

[1106/202147.589759:ERROR:process_memory_range.cc(75)] read out of range
[188588:188588:1106/202148.331243:ERROR:gpu_process_host.cc(1006)] GPU process exited unexpectedly: exit_code=133
[188799:188823:1106/202148.466509:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7a6b7e3c1653 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bc1652)
#1 0x7a6b7e31fc14 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1fc13)
#2 0x7a6b7e31faed (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1faec)
#3 0x7a6b7e309ea0 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09e9f)
#4 0x7a6b7e309efe (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09efd)
#5 0x7a6b7e309c87 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09c86)
#6 0x7a6b7f98619a (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8186199)
#7 0x7a6b7f9754a6 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x81754a5)
#8 0x7a6b7fa3a720 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823a71f)
#9 0x7a6b7fa3c1fa (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823c1f9)
#10 0x7a6b7fa45c25 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245c24)
#11 0x7a6b7fa45b0c (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245b0b)
#12 0x7a6b83fa507d (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc7a507c)
#13 0x7a6b83f6cbfc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc76cbfb)
#14 0x7a6b83f40666 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc740665)
#15 0x7a6b83f4fbf3 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74fbf2)
#16 0x7a6b83f4ee66 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74ee65)
#17 0x7a6b79c9c3ab (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x249c3aa)
#18 0x7a6b7e3a8d29 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba8d28)
#19 0x7a6b7e36b49f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b6b49e)
#20 0x7a6b7e382845 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82844)
#21 0x7a6b7e3822c2 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b822c1)
#22 0x7a6b7e382c95 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82c94)
#23 0x7a6b7e3e49bc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6be49bb)
#24 0x7a6b7e383027 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b83026)
#25 0x7a6b7e34d66f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b4d66e)
#26 0x7a6b7e3a3eb8 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba3eb7)
#27 0x7a6b7e3a4009 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba4008)
#28 0x7a6b7e3b659f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bb659e)
#29 0x7a6b77697d02 start_thread
Task trace:
#0 0x7a6b83f5069b (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc75069a)
#1 0x7a6b7eab7958 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x72b7957)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,9481ce98-3d47f4f4,70678518-83ffdacd,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-ee3d6169,a41a7188-b184655b,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "egl-display-type" = "angle:SwANGLE"
  "gpu-gl-renderer" = "ANGLE (Google, Vulkan 1.3.0 (SwiftShader Device (Subzero) (0x0000C0DE)), SwiftShader driver-5.0.0)"
  "gpu-gl-vendor" = "Google Inc. (Google)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "5.0.0"
  "gpu_count" = "0"
  "gpu-devid" = "0xffff"
  "gpu-venid" = "0xffff"
  "reentry_guard_tls_slot" = "unused"
  "switch-14" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-13" = "--no-sandbox"
  "switch-12" = "--enable-node-worker"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=3,i,8506984141592606806,1490836874607005784"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorn"
  "switch-4" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=188590"
  "switch-1" = "--no-sandbox"
  "num-switches" = "16"
  "osarch" = "x86_64"
  "pid" = "188799"
  "ptype" = "gpu-process"

[1106/202148.477825:ERROR:process_memory_range.cc(75)] read out of range
[188588:188588:1106/202149.035295:ERROR:gpu_process_host.cc(1006)] GPU process exited unexpectedly: exit_code=133
[188830:188842:1106/202149.130219:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x70b4e4bc1653 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bc1652)
#1 0x70b4e4b1fc14 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1fc13)
#2 0x70b4e4b1faed (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1faec)
#3 0x70b4e4b09ea0 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09e9f)
#4 0x70b4e4b09efe (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09efd)
#5 0x70b4e4b09c87 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09c86)
#6 0x70b4e618619a (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8186199)
#7 0x70b4e61754a6 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x81754a5)
#8 0x70b4e623a720 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823a71f)
#9 0x70b4e623c1fa (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823c1f9)
#10 0x70b4e6245c25 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245c24)
#11 0x70b4e6245b0c (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245b0b)
#12 0x70b4ea7a507d (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc7a507c)
#13 0x70b4ea76cbfc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc76cbfb)
#14 0x70b4ea740666 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc740665)
#15 0x70b4ea74fbf3 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74fbf2)
#16 0x70b4ea74ee66 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74ee65)
#17 0x70b4e049c3ab (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x249c3aa)
#18 0x70b4e4ba8d29 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba8d28)
#19 0x70b4e4b6b49f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b6b49e)
#20 0x70b4e4b82845 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82844)
#21 0x70b4e4b822c2 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b822c1)
#22 0x70b4e4b82c95 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82c94)
#23 0x70b4e4be49bc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6be49bb)
#24 0x70b4e4b83027 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b83026)
#25 0x70b4e4b4d66f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b4d66e)
#26 0x70b4e4ba3eb8 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba3eb7)
#27 0x70b4e4ba4009 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba4008)
#28 0x70b4e4bb659f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bb659e)
#29 0x70b4dde97d02 start_thread
Task trace:
#0 0x70b4ea75069b (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc75069a)
#1 0x70b4e52b7958 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x72b7957)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,9481ce98-3d47f4f4,70678518-83ffdacd,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-ee3d6169,a41a7188-b184655b,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-13" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-12" = "--no-sandbox"
  "switch-11" = "--enable-node-worker"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=3,i,8506984141592606806,1490836874607005784"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorn"
  "switch-4" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=188590"
  "switch-1" = "--no-sandbox"
  "num-switches" = "15"
  "osarch" = "x86_64"
  "pid" = "188830"
  "ptype" = "gpu-process"

[1106/202149.139641:ERROR:process_memory_range.cc(75)] read out of range
[188588:188588:1106/202149.506621:ERROR:gpu_process_host.cc(1006)] GPU process exited unexpectedly: exit_code=133
[188849:188860:1106/202149.589832:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x737504bc1653 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bc1652)
#1 0x737504b1fc14 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1fc13)
#2 0x737504b1faed (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1faec)
#3 0x737504b09ea0 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09e9f)
#4 0x737504b09efe (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09efd)
#5 0x737504b09c87 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09c86)
#6 0x73750618619a (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8186199)
#7 0x7375061754a6 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x81754a5)
#8 0x73750623a720 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823a71f)
#9 0x73750623c1fa (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823c1f9)
#10 0x737506245c25 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245c24)
#11 0x737506245b0c (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245b0b)
#12 0x73750a7a507d (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc7a507c)
#13 0x73750a76cbfc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc76cbfb)
#14 0x73750a740666 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc740665)
#15 0x73750a74fbf3 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74fbf2)
#16 0x73750a74ee66 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74ee65)
#17 0x73750049c3ab (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x249c3aa)
#18 0x737504ba8d29 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba8d28)
#19 0x737504b6b49f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b6b49e)
#20 0x737504b82845 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82844)
#21 0x737504b822c2 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b822c1)
#22 0x737504b82c95 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82c94)
#23 0x737504be49bc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6be49bb)
#24 0x737504b83027 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b83026)
#25 0x737504b4d66f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b4d66e)
#26 0x737504ba3eb8 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba3eb7)
#27 0x737504ba4009 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba4008)
#28 0x737504bb659f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bb659e)
#29 0x7374fde97d02 start_thread
Task trace:
#0 0x73750a75069b (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc75069a)
#1 0x7375052b7958 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x72b7957)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,9481ce98-3d47f4f4,70678518-83ffdacd,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-ee3d6169,a41a7188-b184655b,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-13" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-12" = "--no-sandbox"
  "switch-11" = "--enable-node-worker"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=3,i,8506984141592606806,1490836874607005784"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorn"
  "switch-4" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=188590"
  "switch-1" = "--no-sandbox"
  "num-switches" = "15"
  "osarch" = "x86_64"
  "pid" = "188849"
  "ptype" = "gpu-process"

[1106/202149.622387:ERROR:process_memory_range.cc(75)] read out of range
[188588:188588:1106/202150.011249:ERROR:gpu_process_host.cc(1006)] GPU process exited unexpectedly: exit_code=133
[188875:188887:1106/202150.120711:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x752cda9c1653 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bc1652)
#1 0x752cda91fc14 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1fc13)
#2 0x752cda91faed (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1faec)
#3 0x752cda909ea0 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09e9f)
#4 0x752cda909efe (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09efd)
#5 0x752cda909c87 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b09c86)
#6 0x752cdbf8619a (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8186199)
#7 0x752cdbf754a6 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x81754a5)
#8 0x752cdc03a720 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823a71f)
#9 0x752cdc03c1fa (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x823c1f9)
#10 0x752cdc045c25 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245c24)
#11 0x752cdc045b0c (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x8245b0b)
#12 0x752ce05a507d (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc7a507c)
#13 0x752ce056cbfc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc76cbfb)
#14 0x752ce0540666 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc740665)
#15 0x752ce054fbf3 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74fbf2)
#16 0x752ce054ee66 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc74ee65)
#17 0x752cd629c3ab (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x249c3aa)
#18 0x752cda9a8d29 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba8d28)
#19 0x752cda96b49f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b6b49e)
#20 0x752cda982845 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82844)
#21 0x752cda9822c2 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b822c1)
#22 0x752cda982c95 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82c94)
#23 0x752cda9e49bc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6be49bb)
#24 0x752cda983027 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b83026)
#25 0x752cda94d66f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b4d66e)
#26 0x752cda9a3eb8 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba3eb7)
#27 0x752cda9a4009 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6ba4008)
#28 0x752cda9b659f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bb659e)
#29 0x752cd3c97d02 start_thread
Task trace:
#0 0x752ce055069b (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0xc75069a)
#1 0x752cdb0b7958 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x72b7957)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,9481ce98-3d47f4f4,70678518-83ffdacd,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-ee3d6169,a41a7188-b184655b,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-13" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-12" = "--no-sandbox"
  "switch-11" = "--enable-node-worker"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=3,i,8506984141592606806,1490836874607005784"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorn"
  "switch-4" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=188590"
  "switch-1" = "--no-sandbox"
  "num-switches" = "15"
  "osarch" = "x86_64"
  "pid" = "188875"
  "ptype" = "gpu-process"

[1106/202150.128230:ERROR:process_memory_range.cc(75)] read out of range
[188588:188588:1106/202150.501777:ERROR:gpu_process_host.cc(1006)] GPU process exited unexpectedly: exit_code=133
[188588:188588:1106/202150.501808:FATAL:gpu_data_manager_impl_private.cc(448)] GPU process isn't usable. Goodbye.
#0 0x7256191c1653 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6bc1652)
#1 0x72561911fc14 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b1fc13)
#2 0x7256191206a9 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b206a8)
#3 0x7256172e1307 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x4ce1306)
#4 0x7256172de421 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x4cde420)
#5 0x7256172dcf9b (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x4cdcf9a)
#6 0x7256172e91a9 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x4ce91a8)
#7 0x7256172ea797 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x4cea796)
#8 0x7256170e0004 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x4ae0003)
#9 0x725619d7f8e3 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x777f8e2)
#10 0x72561989f135 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x729f134)
#11 0x725619d837a2 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x77837a1)
#12 0x725619d84ccd (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x7784ccc)
#13 0x72561989a00f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x729a00e)
#14 0x72561989a9c3 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x729a9c2)
#15 0x7256154f6369 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x2ef6368)
#16 0x725614c74303 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x2674302)
#17 0x7256198b7779 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x72b7778)
#18 0x7256198b7ae5 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x72b7ae4)
#19 0x72561916b49f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b6b49e)
#20 0x725619182845 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82844)
#21 0x7256191822c2 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b822c1)
#22 0x725619182c95 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b82c94)
#23 0x7256191e49bc (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6be49bb)
#24 0x725619183027 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b83026)
#25 0x72561914d66f (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6b4d66e)
#26 0x7256170fbd0a (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x4afbd09)
#27 0x7256170fd902 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x4afd901)
#28 0x7256170f95d8 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x4af95d7)
#29 0x72561866ed6d (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x606ed6c)
#30 0x725618670307 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x6070306)
#31 0x7256186700f0 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x60700ef)
#32 0x72561866d8b1 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x606d8b0)
#33 0x72561866ded7 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x606ded6)
#34 0x725614a962e6 ChromeMain
#35 0x72561240c27e __libc_start_call_main
Task trace:
#0 0x7256198b7958 (/nix/store/cg5pba8aw2lwalsx536s39wz6sb85xz2-popcorntime-0.5.1/opt/popcorntime/lib/libnw.so+0x72b7957)
Crash keys:
  "total-discardable-memory-allocated" = "4194304"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "extension-1" = "hecfofbbdfadifpemejbbdcjmfmboohj"
  "num-extensions" = "1"
  "switch-5" = "--no-zygote"
  "switch-4" = "--no-sandbox"
  "reentry_guard_tls_slot" = "unused"
  "variations" = "f38ef081-ca7d8d80,9481ce98-3d47f4f4,70678518-83ffdacd,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-ee3d6169,a41a7188-b184655b,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "switch-3" = "--user-data-dir=/home/myusername/.config/Popcorn-Time"
  "switch-2" = "--no-sandbox"
  "switch-1" = "--enable-node-worker"
  "num-switches" = "7"
  "osarch" = "x86_64"
  "pid" = "188588"
  "ptype" = "browser"

[1106/202150.511233:ERROR:process_memory_range.cc(75)] read out of range
```
### Steps To Reproduce

Steps to reproduce the behavior:

1. Install `popcorntime` with the following `flake.nix`:

    ```nix
    {
      description = "My user-level packages for myusername@myhost";

      inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

      outputs = {
        self,
        nixpkgs,
      }: let
        system = "x86_64-linux";
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        packages.${system}.default = pkgs.buildEnv {
          name = "my-declaratively-installed-packages";
          paths = with pkgs; [
            alejandra
            ngrok
            jq
            jump
            popcorntime
            vlc
            yq
          ];
        };
      };
    }
    ```
2. Run `popcorntime` on a terminal - you should get the output shown above and get a black screen that closes itself after a few seconds.

### Expected behavior

The `popcorntime` app opens normally.

### Screenshots

None.

### Additional context

None.

### Notify maintainers

@onny

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.7`
 - nixpkgs: `/home/myusername/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354081
