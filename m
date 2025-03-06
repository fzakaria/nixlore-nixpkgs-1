From: "gtebbutt" <gtebbutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia open: driver won't start after update `570.124.04`
Date: Thu, 06 Mar 2025 20:22:54 +0000
Message-ID: <387592.c2704860865@nixpkgs.nixlore.dev>
In-Reply-To: <387592@nixpkgs.nixlore.dev>
References: <387592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387592#issuecomment-2704860865
X-GitHub-Login: gtebbutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a similar issue with a slightly different error on the same driver version:

```
[    6.599434] [drm] [nvidia-drm] [GPU ID 0x00000300] Loading driver
[    7.459290] [drm:nv_drm_load [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000300] Failed to allocate NvKmsKapiDevice
[    7.459999] [drm:nv_drm_register_drm_device [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000300] Failed to register device
```

Looks like there are one or two reports of similar problems in the [NVIDIA forum](https://forums.developer.nvidia.com/search?q=NvKmsKapiDevice%20order%3Alatest), but I couldn't see any helpful answers there.
