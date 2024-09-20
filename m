From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: Missing amd and intel gpu encoding deps
Date: Fri, 20 Sep 2024 15:27:12 +0000
Message-ID: <343169.c2363989523@nixpkgs.nixlore.dev>
In-Reply-To: <343169@nixpkgs.nixlore.dev>
References: <343169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343169#issuecomment-2363989523
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my log, the sunshine devs replied saying its because we use stock ffmpeg so take that as you will.
```
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Screencasting with KMS
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: /dev/dri/card1 -> amdgpu
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Found monitor for DRM screencasting
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Found connector ID [107]
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Found cursor plane [82]
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: VA-API version 1.21.0
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: Found init function __vaDriverInit_1_21
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: va_openDriver() returns 0
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: SDR color coding [Rec. 709]
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Color depth: 10-bit
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Color range: [JPEG]
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: VA-API version 1.21.0
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: Found init function __vaDriverInit_1_21
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: va_openDriver() returns 0
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Error: [hevc_vaapi @ 0x406cb480] No usable encoding entrypoint found for profile VAProfileHEVCMain10 (18).
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Retrying with fallback configuration options for [hevc_vaapi] after error: Function not implemented
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: VA-API version 1.21.0
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: Found init function __vaDriverInit_1_21
Sep 20 11:23:00 Mythra sunshine[2717]: libva info: va_openDriver() returns 0
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Warning: [hevc_vaapi @ 0x4070d540] Driver does not support some wanted packed headers (wanted 0xd, found 0x1).
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info:
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: // Ignore any errors mentioned above, they are not relevant. //
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info:
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Found H.264 encoder: h264_vaapi [vaapi]
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Found HEVC encoder: hevc_vaapi [vaapi]
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Adding avahi service Sunshine
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Configuration UI available at [https://localhost:47990]
Sep 20 11:23:01 Mythra sunshine[2717]: [2024:09:20:11:23:01]: Info: Avahi service Sunshine successfully established.
```

This might work, but I don't know this program well enough to really understand.
