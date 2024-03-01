From: "shad0wcrawl3r" <shad0wcrawl3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Fri, 01 Mar 2024 05:58:16 +0000
Message-ID: <291451.c1972562937@nixpkgs.nixlore.dev>
In-Reply-To: <291451@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#issuecomment-1972562937
X-GitHub-Login: shad0wcrawl3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could build your PR but was not able to even get to the login screen. All I see is a white window with a bunch of errors on the terminal. 
P.S. I tested this on a Arch Linux Machine with Nix installed. I will test on my NixOS machine (where my version of zoho-mail worked) on the weekend and update here after.
```
[98299:0301/055447.411809:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[98299:0301/055447.411920:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[98299:0301/055447.411970:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[98299:0301/055447.412253:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[98299:0301/055447.412310:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[98299:0301/055447.412349:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[98299:0301/055447.412384:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[98299:0301/055447.412425:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[98299:0301/055447.414336:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[98299:0301/055447.414493:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[98299:0301/055447.414536:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[98299:0301/055447.414816:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[98299:0301/055447.414867:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[98299:0301/055447.414893:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[98299:0301/055447.414924:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[98299:0301/055447.414953:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[98299:0301/055447.418782:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[98267:0301/055447.424173:ERROR:platform_font_skia.cc(252)] Could not find any font: Sans, sans. Falling back to the default
[98267:0301/055447.439710:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.portal.Settings.Read: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
[98335:0301/055447.468851:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[98335:0301/055447.468934:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[98335:0301/055447.468974:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[98335:0301/055447.469169:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[98335:0301/055447.469202:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[98335:0301/055447.469226:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[98335:0301/055447.469249:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[98335:0301/055447.469274:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[98335:0301/055447.470133:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[98335:0301/055447.470174:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[98335:0301/055447.470197:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[98335:0301/055447.470355:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[98335:0301/055447.470385:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[98335:0301/055447.470406:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[98335:0301/055447.470427:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[98335:0301/055447.470448:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[98335:0301/055447.471386:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
MESA-LOADER: failed to open nvidia-drm: /nix/store/ax9952vwkgzv8af9k5dasbabdr51xcz8-mesa-24.0.1/lib/gbm/nvidia-drm_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm:/nix/store/ax9952vwkgzv8af9k5dasbabdr51xcz8-mesa-24.0.1/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open radeonsi: /run/opengl-driver/lib/dri/radeonsi_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
[98313:0301/055447.540971:ERROR:command_buffer_proxy_impl.cc(128)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer
```
