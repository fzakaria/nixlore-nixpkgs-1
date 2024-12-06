From: "NicoleKai" <NicoleKai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasticity unusably slow (Wayland)
Date: Fri, 06 Dec 2024 00:05:35 +0000
Message-ID: <362248.c2521765999@nixpkgs.nixlore.dev>
In-Reply-To: <362248@nixpkgs.nixlore.dev>
References: <362248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362248#issuecomment-2521765999
X-GitHub-Login: NicoleKai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switched to x11. it is still unusably slow. here is the log 

```
17:00:36.356 › MAIN: Process starting...
17:00:36.358 › MAIN: Lock taken
17:00:36.359 › MAIN: Application version 24.2.6
17:00:36.360 › MAIN: ...Process started
[63962:1205/170036.412774:ERROR:socket_posix.cc(150)] bind() failed: Address already in use (98)
[63962:1205/170036.412816:ERROR:devtools_http_handler.cc(297)] Cannot start http server for devtools.
17:00:36.414 › MAIN: App ready
[70482:1205/170036.415196:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[70482:1205/170036.415260:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[70482:1205/170036.415289:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[70482:1205/170036.415344:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[70482:1205/170036.415379:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[70482:1205/170036.415404:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[70482:1205/170036.415424:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[70482:1205/170036.416281:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[70498:1205/170036.445114:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[70498:1205/170036.445194:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[70498:1205/170036.445218:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[70498:1205/170036.445283:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[70498:1205/170036.445311:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[70498:1205/170036.445334:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[70498:1205/170036.445355:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[70498:1205/170036.446248:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
```
