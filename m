From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 4.0.0-unstable-2024-12-06
Date: Fri, 27 Dec 2024 10:55:47 +0000
Message-ID: <362352.c2563579171@nixpkgs.nixlore.dev>
In-Reply-To: <362352@nixpkgs.nixlore.dev>
References: <362352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362352#issuecomment-2563579171
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to the latest commit and rebased onto master. Now I have entirely different error:

```
VLC media player 4.0.0-dev Otto Chriek (revision 1e70019a37b98df18f66eacd98b98dfc8528014d)
[00000000255f9b80] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
libva info: VA-API version 1.22.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 0
[000071835d129670] vaapi generic: Using VA-API NVDEC driver [direct backend]
wl_display#1: error 1: invalid arguments for wl_subcompositor#35.get_subsurface
[qt] (qt.qpa.wayland) eglSwapBuffers failed with 0x3000, surface: 0x7183cf8b75d0
```

Will open an upstream issue about this

EDIT: The error changed again to the previous message
