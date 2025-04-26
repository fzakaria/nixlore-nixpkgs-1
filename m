From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Videos don't play - hardware video decoding using libva fails on nvidia
Date: Sat, 26 Apr 2025 16:28:39 +0000
Message-ID: <401985.c2832414616@nixpkgs.nixlore.dev>
In-Reply-To: <401985@nixpkgs.nixlore.dev>
References: <401985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401985#issuecomment-2832414616
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant section is this:

```
libva info: VA-API version 1.22.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
libva info: va_openDriver() returns 1
[RDD 37216: MediaSupervisor #1]: D/PlatformDecoderModule FFMPEG:   vaInitialize failed.
```

What are your settings below  `hardware.graphics` and `hardware.nvidia`? Does that `/run/opengl-driver/lib/dri/nvidia_drv_video.so` exist?
