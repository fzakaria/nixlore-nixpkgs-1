From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: clip exporter fails
Date: Fri, 07 Nov 2025 23:32:10 +0000
Message-ID: <404146.c3505373447@nixpkgs.nixlore.dev>
In-Reply-To: <404146@nixpkgs.nixlore.dev>
References: <404146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404146#issuecomment-3505373447
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a very similar failure, but AMD hardware is properly detected - but it seems like it'd prefer a 32-bit version.

```
[2025-11-08 00:21:31] Attempting to save a clip to clip_1808500_20251107_232131 from background, timeline_180850020251107_221645[3663365] to timeline_180850020251107_221645[3687807]: 1 timelines, NOT including current, BACKGROUND recording
[2025-11-08 00:21:31] BCreateHwDeviceContext AMD Hardware VAAPI ...
[2025-11-08 00:21:31] libav: libva: dlopen of /run/opengl-driver/lib/dri/radeonsi_drv_video.so failed: /run/opengl-driver/lib/dri/radeonsi_drv_video.so: wrong ELF class: ELFCLASS64
[2025-11-08 00:21:31] 
[2025-11-08 00:21:31] libav: libva: dlopen of /run/opengl-driver/lib/dri/radeonsi_drv_video.so failed: /run/opengl-driver/lib/dri/radeonsi_drv_video.so: wrong ELF class: ELFCLASS64
[2025-11-08 00:21:31] ... success.
[2025-11-08 00:21:31] libav: Hardware does not support image size 5120x1440 (constraints: width 64-4096 height 64-4096).
[2025-11-08 00:21:31] 
[2025-11-08 00:21:31] libav: Hardware does not support image size 5120x1440 (constraints: width 64-4096 height 64-4096).
[2025-11-08 00:21:31] libav: Failed setup for format vaapi: hwaccel initialisation returned error.
[2025-11-08 00:21:31] 
[2025-11-08 00:21:31] libav: Failed setup for format vaapi: hwaccel initialisation returned error.
[2025-11-08 00:21:31] Failed to get HW surface format
[2025-11-08 00:21:31] libav: decode_slice_header error
[2025-11-08 00:21:31] 
[2025-11-08 00:21:31] libav: decode_slice_header error
[2025-11-08 00:21:31] libav: no frame!
[2025-11-08 00:21:31] 
[2025-11-08 00:21:31] libav: no frame!
[2025-11-08 00:21:31] libav: Hardware does not support image size 5120x1440 (constraints: width 64-4096 height 64-4096).
[2025-11-08 00:21:31] 
[2025-11-08 00:21:31] libav: Hardware does not support image size 5120x1440 (constraints: width 64-4096 height 64-4096).
[2025-11-08 00:21:31] libav: Failed setup for format vaapi: hwaccel initialisation returned error.
[2025-11-08 00:21:31] 
[2025-11-08 00:21:31] libav: Failed setup for format vaapi: hwaccel initialisation returned error.
[2025-11-08 00:21:31] Failed to get HW surface format
[2025-11-08 00:21:31] libav: decode_slice_header error
[2025-11-08 00:21:31] 
[2025-11-08 00:21:31] libav: decode_slice_header error
[2025-11-08 00:21:31] libav: no frame!
[2025-11-08 00:21:31] 
[2025-11-08 00:21:31] libav: no frame!
[2025-11-08 00:21:31] Failed to get thumbnail frame from MPD /home/aurelia/.local/share/Steam/userdata/38053580/gamerecordings/clips/clip_1808500_20251107_232131/video/bg_1808500_20251107_224313_0/session.mpd
[2025-11-08 00:21:31] Clip save failed with Failure
```
