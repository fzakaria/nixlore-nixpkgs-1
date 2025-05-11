From: "theinhumaneme" <theinhumaneme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Houdoku
Date: Sun, 11 May 2025 16:27:17 +0000
Message-ID: <284248.c2869967344@nixpkgs.nixlore.dev>
In-Reply-To: <284248@nixpkgs.nixlore.dev>
References: <284248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284248#issuecomment-2869967344
X-GitHub-Login: theinhumaneme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raspher I was trying to package houdoku here is my [package.nix](https://gist.github.com/theinhumaneme/a32f1188650224dece0885570470e582) I have followed the [wiki](https://wiki.nixos.org/wiki/Appimage) to package a AppImage on nixos

I hope this is of help to you, if you could complete this packing when you have time

I get the following error when I run the application and white blank screen when the application launches

```
Starting Houdoku main process (client version 2.16.0)
Creating filesystem IPC handlers in main...
Creating tracker IPC handlers in main...
Creating Discord IPC handlers in main...
Creating updater IPC handlers in main...
Gtk-Message: 16:26:06.986: Failed to load module "canberra-gtk-module"
Gtk-Message: 16:26:06.987: Failed to load module "canberra-gtk-module"
[67688:0511/162607.012668:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[67688:0511/162607.012833:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[67688:0511/162607.012882:ERROR:gl_display.cc(767)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[67688:0511/162607.013099:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[67688:0511/162607.013147:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[67688:0511/162607.013172:ERROR:gl_display.cc(767)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[67688:0511/162607.013199:ERROR:gl_display.cc(801)] Initialization of all EGL display types failed.
[67688:0511/162607.013225:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[67688:0511/162607.014954:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[67688:0511/162607.015039:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[67688:0511/162607.015115:ERROR:gl_display.cc(767)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[67688:0511/162607.015393:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[67688:0511/162607.015459:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[67688:0511/162607.015503:ERROR:gl_display.cc(767)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[67688:0511/162607.015540:ERROR:gl_display.cc(801)] Initialization of all EGL display types failed.
[67688:0511/162607.015589:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[67688:0511/162607.016543:ERROR:viz_main_impl.cc(166)] Exiting GPU process due to errors during initialization
[67654:0511/162607.035330:ERROR:platform_font_skia.cc(255)] Could not find any font: Adwaita Sans, sans. Falling back to the default
Creating extension IPC handlers in main...
Checking for Tiyo plugin...
Loaded Tiyo plugin v1.0.3; it has 44 extensions
Initializing filesystem extension...
[67720:0511/162607.361036:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[67720:0511/162607.361120:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[67720:0511/162607.361154:ERROR:gl_display.cc(767)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[67720:0511/162607.361381:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[67720:0511/162607.361429:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[67720:0511/162607.361462:ERROR:gl_display.cc(767)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[67720:0511/162607.361515:ERROR:gl_display.cc(801)] Initialization of all EGL display types failed.
[67720:0511/162607.361553:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[67720:0511/162607.363321:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[67720:0511/162607.363369:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[67720:0511/162607.363397:ERROR:gl_display.cc(767)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[67720:0511/162607.363548:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[67720:0511/162607.363584:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[67720:0511/162607.363611:ERROR:gl_display.cc(767)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[67720:0511/162607.363636:ERROR:gl_display.cc(801)] Initialization of all EGL display types failed.
[67720:0511/162607.363663:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[67720:0511/162607.364678:ERROR:viz_main_impl.cc(166)] Exiting GPU process due to errors during initialization
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Handling check for updates request...
Checking for update
Update for version 2.16.0 is not available (latest version: 2.16.0, downgrade is disallowed).
Already up-to-date at version 2.16.0
```
