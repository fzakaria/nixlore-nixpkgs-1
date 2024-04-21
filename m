From: "RoccoRakete" <RoccoRakete@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Betaflight Configurator won't launch.
Date: Sun, 21 Apr 2024 16:21:07 +0000
Message-ID: <305779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305779
X-GitHub-Login: RoccoRakete
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Betaflight Configurator doesn't launch correctly. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Betaflight Configurator

### Expected behavior
Betaflight Configurator should launch

### Notify maintainers

@wucke13  

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos-23.11"`
 - nixpkgs: `/nix/store/v4pcs3nzx54m5bmxd39win0rgl2d2hbx-source`
```

### Console Output:

```

(nw:51507): Gtk-WARNING **: 18:20:39.843: Theme parsing error: gtk.css:7793:16: 'border-spacing' is not a valid property name
[51507:51525:0421/182039.910766:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: Keine derartige Schnittstelle »org.freedesktop.portal.FileChooser«
[51507:51525:0421/182039.910826:ERROR:select_file_dialog_linux_portal.cc(286)] Failed to read portal version property
[51507:51507:0421/182039.915990:ERROR:policy_logger.cc(157)] :components/enterprise/browser/controller/chrome_browser_cloud_management_controller.cc(161) Cloud management controller initialization aborted as CBCM is not enabled. Please use the `--enable-chrome-browser-cloud-management` command line flag to enable it if you are not using the official Google Chrome build.
[0421/182039.968460:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0421/182039.968748:ERROR:process_memory_range.cc(75)] read out of range
[51541:51541:0421/182039.993961:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51541:51541:0421/182039.994078:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51541:51541:0421/182039.994098:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[51541:51541:0421/182039.994225:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51541:51541:0421/182039.994263:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51541:51541:0421/182039.994279:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[51541:51541:0421/182039.994294:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[51541:51541:0421/182039.994314:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[51541:51541:0421/182039.997844:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51541:51541:0421/182039.997894:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51541:51541:0421/182039.997910:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[51541:51541:0421/182039.997981:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51541:51541:0421/182039.998015:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51541:51541:0421/182039.998028:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[51541:51541:0421/182039.998041:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[51541:51541:0421/182039.998053:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[51541:51541:0421/182040.000747:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[51571:51571:0421/182040.080541:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51571:51571:0421/182040.080606:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51571:51571:0421/182040.080613:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[51571:51571:0421/182040.080667:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51571:51571:0421/182040.080684:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51571:51571:0421/182040.080692:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[51571:51571:0421/182040.080699:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[51571:51571:0421/182040.080710:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[51571:51571:0421/182040.082480:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51571:51571:0421/182040.082503:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51571:51571:0421/182040.082512:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[51571:51571:0421/182040.082545:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51571:51571:0421/182040.082558:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[51571:51571:0421/182040.082564:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[51571:51571:0421/182040.082570:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[51571:51571:0421/182040.082576:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[51571:51571:0421/182040.084003:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[51593:51626:0421/182040.252191:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f1e4fa4f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7f1e4f9ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7f1e4f9ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7f1e4f998bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7f1e4f998c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7f1e4f9988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7f1e5102200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7f1e51011086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7f1e510d7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7f1e510d90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7f1e510e2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7f1e510e29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7f1e556ac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7f1e556749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7f1e55648868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7f1e55657cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7f1e55656f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7f1e4b2513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7f1e4fa36529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7f1e4f9fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7f1e4fa11a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7f1e4fa114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7f1e4fa11e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7f1e4fa70fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#24 0x7f1e4fa12217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#25 0x7f1e4f9dcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#26 0x7f1e4fa31748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#27 0x7f1e4fa3188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#28 0x7f1e4fa4418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#29 0x7f1e48ca1272 start_thread
Task trace:
#0 0x7f1e5565877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7f1e50151c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "gpu-gl-context-is-virtual" = "0"
  "gpu-url-chunk-chrome" = "chrome://gpu/RenderThreadImpl::CreateOffscreenContext/RenderWorker"
  "gr-context-type" = "0"
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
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
  "switch-12" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=0,i,9982393277416050521,1523199954935497243"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/zdl7r88219h7r4qzzbqmy9gzb9xpbv0f-betafli"
  "switch-4" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=51512"
  "switch-1" = "--no-sandbox"
  "num-switches" = "16"
  "commandline-disabled-feature-1" = "nw2"
  "osarch" = "x86_64"
  "pid" = "51593"
  "ptype" = "gpu-process"

[0421/182040.282910:ERROR:process_memory_range.cc(75)] read out of range
[51507:51507:0421/182041.008032:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[51652:51677:0421/182041.153106:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7fe3db24f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7fe3db1ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7fe3db1ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7fe3db198bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7fe3db198c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7fe3db1988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7fe3dc82200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7fe3dc811086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7fe3dc8d7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7fe3dc8d90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7fe3dc8e2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7fe3dc8e29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7fe3e0eac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7fe3e0e749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7fe3e0e48868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7fe3e0e57cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7fe3e0e56f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7fe3d6a513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7fe3db236529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7fe3db1fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7fe3db211a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7fe3db2114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7fe3db211e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7fe3db270fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#24 0x7fe3db212217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#25 0x7fe3db1dcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#26 0x7fe3db231748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#27 0x7fe3db23188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#28 0x7fe3db24418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#29 0x7fe3d44a1272 start_thread
Task trace:
#0 0x7fe3e0e5877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7fe3db951c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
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
  "switch-12" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=0,i,9982393277416050521,1523199954935497243"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/zdl7r88219h7r4qzzbqmy9gzb9xpbv0f-betafli"
  "switch-4" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=51512"
  "switch-1" = "--no-sandbox"
  "num-switches" = "16"
  "commandline-disabled-feature-1" = "nw2"
  "osarch" = "x86_64"
  "pid" = "51652"
  "ptype" = "gpu-process"

[0421/182041.171416:ERROR:process_memory_range.cc(75)] read out of range
[51507:51507:0421/182041.798259:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[51689:51713:0421/182041.951700:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f443704f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7f4436fae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7f4436fae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7f4436f98bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7f4436f98c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7f4436f988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7f443862200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7f4438611086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7f44386d7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7f44386d90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7f44386e2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7f44386e29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7f443ccac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7f443cc749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7f443cc48868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7f443cc57cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7f443cc56f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7f44328513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7f4437036529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7f4436ffa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7f4437011a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7f44370114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7f4437011e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7f4437070fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#24 0x7f4437012217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#25 0x7f4436fdcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#26 0x7f4437031748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#27 0x7f443703188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#28 0x7f443704418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#29 0x7f44302a1272 start_thread
Task trace:
#0 0x7f443cc5877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7f4437751c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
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
  "switch-12" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=0,i,9982393277416050521,1523199954935497243"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/zdl7r88219h7r4qzzbqmy9gzb9xpbv0f-betafli"
  "switch-4" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=51512"
  "switch-1" = "--no-sandbox"
  "num-switches" = "16"
  "commandline-disabled-feature-1" = "nw2"
  "osarch" = "x86_64"
  "pid" = "51689"
  "ptype" = "gpu-process"

[0421/182041.970244:ERROR:process_memory_range.cc(75)] read out of range
[51507:51507:0421/182042.624686:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[51725:51733:0421/182042.762749:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f991764f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7f99175ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7f99175ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7f9917598bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7f9917598c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7f99175988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7f9918c2200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7f9918c11086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7f9918cd7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7f9918cd90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7f9918ce2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7f9918ce29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7f991d2ac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7f991d2749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7f991d248868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7f991d257cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7f991d256f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7f9912e513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7f9917636529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7f99175fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7f9917611a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7f99176114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7f9917611e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7f9917670fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#24 0x7f9917612217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#25 0x7f99175dcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#26 0x7f9917631748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#27 0x7f991763188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#28 0x7f991764418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#29 0x7f99108a1272 start_thread
Task trace:
#0 0x7f991d25877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7f9917d51c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-11" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=0,i,9982393277416050521,1523199954935497243"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/zdl7r88219h7r4qzzbqmy9gzb9xpbv0f-betafli"
  "switch-4" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=51512"
  "switch-1" = "--no-sandbox"
  "num-switches" = "15"
  "commandline-disabled-feature-1" = "nw2"
  "osarch" = "x86_64"
  "pid" = "51725"
  "ptype" = "gpu-process"

[0421/182042.779069:ERROR:process_memory_range.cc(75)] read out of range
[51507:51507:0421/182043.242004:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[51745:51753:0421/182043.326409:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7fa00584f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7fa0057ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7fa0057ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7fa005798bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7fa005798c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7fa0057988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7fa006e2200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7fa006e11086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7fa006ed7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7fa006ed90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7fa006ee2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7fa006ee29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7fa00b4ac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7fa00b4749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7fa00b448868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7fa00b457cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7fa00b456f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7fa0010513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7fa005836529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7fa0057fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7fa005811a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7fa0058114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7fa005811e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7fa005870fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#24 0x7fa005812217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#25 0x7fa0057dcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#26 0x7fa005831748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#27 0x7fa00583188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#28 0x7fa00584418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#29 0x7f9ffeaa1272 start_thread
Task trace:
#0 0x7fa00b45877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7fa005f51c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-11" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=0,i,9982393277416050521,1523199954935497243"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/zdl7r88219h7r4qzzbqmy9gzb9xpbv0f-betafli"
  "switch-4" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=51512"
  "switch-1" = "--no-sandbox"
  "num-switches" = "15"
  "commandline-disabled-feature-1" = "nw2"
  "osarch" = "x86_64"
  "pid" = "51745"
  "ptype" = "gpu-process"

[0421/182043.343847:ERROR:process_memory_range.cc(75)] read out of range
[51507:51507:0421/182043.653422:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[51763:51771:0421/182043.754171:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f59c324f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7f59c31ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7f59c31ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7f59c3198bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7f59c3198c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7f59c31988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7f59c482200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7f59c4811086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7f59c48d7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7f59c48d90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7f59c48e2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7f59c48e29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7f59c8eac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7f59c8e749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7f59c8e48868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7f59c8e57cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7f59c8e56f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7f59bea513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7f59c3236529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7f59c31fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7f59c3211a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7f59c32114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7f59c3211e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7f59c3270fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#24 0x7f59c3212217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#25 0x7f59c31dcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#26 0x7f59c3231748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#27 0x7f59c323188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#28 0x7f59c324418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#29 0x7f59bc4a1272 start_thread
Task trace:
#0 0x7f59c8e5877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7f59c3951c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-11" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=0,i,9982393277416050521,1523199954935497243"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/zdl7r88219h7r4qzzbqmy9gzb9xpbv0f-betafli"
  "switch-4" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=51512"
  "switch-1" = "--no-sandbox"
  "num-switches" = "15"
  "commandline-disabled-feature-1" = "nw2"
  "osarch" = "x86_64"
  "pid" = "51763"
  "ptype" = "gpu-process"

[0421/182043.770734:ERROR:process_memory_range.cc(75)] read out of range
[51507:51507:0421/182044.127165:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[51507:51507:0421/182044.127196:FATAL:gpu_data_manager_impl_private.cc(448)] GPU process isn't usable. Goodbye.
#0 0x7fab2ac4f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7fab2abae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7fab2abaf2e9 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6baf2e8)
#3 0x7fab28ce84a7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4ce84a6)
#4 0x7fab28ce5411 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4ce5410)
#5 0x7fab28ce3eeb (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4ce3eea)
#6 0x7fab28cf0463 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4cf0462)
#7 0x7fab28cf1ab7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4cf1ab6)
#8 0x7fab28ad0db4 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4ad0db3)
#9 0x7fab2b820063 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7820062)
#10 0x7fab2b339275 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7339274)
#11 0x7fab2b823f02 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7823f01)
#12 0x7fab2b82548d (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x782548c)
#13 0x7fab2b334153 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7334152)
#14 0x7fab2b334b03 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7334b02)
#15 0x7fab26ea9a49 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x2ea9a48)
#16 0x7fab2661c6b3 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x261c6b2)
#17 0x7fab2b351a69 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351a68)
#18 0x7fab2b351dd5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351dd4)
#19 0x7fab2abfa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7fab2ac11a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7fab2ac114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7fab2ac11e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7fab2ac71641 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c71640)
#24 0x7fab318f4744 g_main_dispatch
#25 0x7fab2ac70f2b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70f2a)
#26 0x7fab2ac12217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#27 0x7fab2abdcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#28 0x7fab28af1c4a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4af1c49)
#29 0x7fab28af3892 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4af3891)
#30 0x7fab28aef4d8 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4aef4d7)
#31 0x7fab2a06a8fa (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x606a8f9)
#32 0x7fab2a06bf1d (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x606bf1c)
#33 0x7fab2a06bd20 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x606bd1f)
#34 0x7fab2a069411 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6069410)
#35 0x7fab2a069a37 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6069a36)
#36 0x7fab2644b2e6 ChromeMain
#37 0x7fab23e3d10e __libc_start_call_main
Task trace:
#0 0x7fab2b351c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "extension-1" = "ajdoecjhplhoahggfmgflfnlechcljoc"
  "num-extensions" = "1"
  "switch-4" = "/nix/store/zdl7r88219h7r4qzzbqmy9gzb9xpbv0f-betaflight-configura"
  "switch-3" = "--no-zygote"
  "reentry_guard_tls_slot" = "unused"
  "variations" = "f38ef081-ca7d8d80,fea8193a-6b8456e2,9481ce98-3d47f4f4,70678518-83ffdacd,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-ee3d6169,a41a7188-b184655b,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "17"
  "switch-2" = "--no-sandbox"
  "switch-1" = "--user-data-dir=/home/martin/.config/betaflight-configurator"
  "num-switches" = "7"
  "commandline-disabled-feature-1" = "nw2"
  "osarch" = "x86_64"
  "pid" = "51507"
  "ptype" = "browser"

[0421/182044.144994:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0421/182044.145228:ERROR:process_memory_range.cc(75)] read out of range
zsh: trace trap (core dumped)  betaflight-configurator
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305779
