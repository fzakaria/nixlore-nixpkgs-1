From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasticity unusably slow (Wayland)
Date: Fri, 06 Dec 2024 00:08:10 +0000
Message-ID: <362248.c2521778869@nixpkgs.nixlore.dev>
In-Reply-To: <362248@nixpkgs.nixlore.dev>
References: <362248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362248#issuecomment-2521778869
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On have test too on my side is 50% more slow than 24.2.4 : 

```
NIXPKGS_ALLOW_UNFREE=1 nix run 'github:nixos/nixpkgs?ref=21de726c192ca9e7cc02a376dda62070272e1046#plasticity' --impure
01:07:06.132 › MAIN: Process starting...
01:07:06.133 › MAIN: Application version 24.2.6
01:07:06.134 › MAIN: ...Process started

DevTools listening on ws://127.0.0.1:9223/devtools/browser/5e570f8b-7258-438b-b555-6c4e149e1cce
01:07:06.186 › MAIN: App ready
[980860:1206/010706.191585:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[980860:1206/010706.191647:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[980860:1206/010706.191661:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[980860:1206/010706.191691:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[980860:1206/010706.191702:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[980860:1206/010706.191713:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[980860:1206/010706.191724:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[980860:1206/010706.192255:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[980877:1206/010706.204536:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[980877:1206/010706.204588:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[980877:1206/010706.204601:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[980877:1206/010706.204644:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[980877:1206/010706.204657:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[980877:1206/010706.204672:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[980877:1206/010706.204684:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[980877:1206/010706.205358:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
01:07:06.380 › RENDER: Process starting...
01:07:06.393 › RENDER: License validity: true
01:07:06.477 › RENDER: ... Process started
01:07:06.515 › MAIN: Main window loaded
[980884:1206/010706.674056:ERROR:gl_utils.cc(319)] [.WebGL-0x261800b39b00]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[980884:1206/010707.185839:ERROR:gl_utils.cc(319)] [.WebGL-0x261800b39b00]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[980884:1206/010707.247060:ERROR:gl_utils.cc(319)] [.WebGL-0x261800b39b00]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[980884:1206/010707.311620:ERROR:gl_utils.cc(319)] [.WebGL-0x261800b39b00]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels (this message will no longer repeat)
```
