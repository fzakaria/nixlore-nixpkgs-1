From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix to detect CUDA libraries
Date: Tue, 25 Mar 2025 03:47:22 +0000
Message-ID: <392458.c2749993893@nixpkgs.nixlore.dev>
In-Reply-To: <392458@nixpkgs.nixlore.dev>
References: <392458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392458#issuecomment-2749993893
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[2025-03-25 09:15:15.460]: Info: Found H.264 encoder: h264_nvenc [nvenc]
[2025-03-25 09:15:15.460]: Info: Found HEVC encoder: hevc_nvenc [nvenc]
[2025-03-25 09:15:15.463]: Info: Executing [Desktop]
[2025-03-25 09:15:15.531]: Info: New streaming session started [active sessions: 1]
[2025-03-25 09:15:15.573]: Info: CLIENT CONNECTED
[2025-03-25 09:15:16.044]: Info: Found [1] outputs
[2025-03-25 09:15:16.045]: Info: Virtual Desktop: 3840x2160
[2025-03-25 09:15:16.045]: Info: XrandR: available
[2025-03-25 09:15:16.045]: Info: -- Output --
[2025-03-25 09:15:16.045]: Info:   Resolution: 3840x2160
[2025-03-25 09:15:16.045]: Info:   Offset: 0x0
[2025-03-25 09:15:16.061]: Info: Setting default sink to: [sink-sunshine-stereo]
[2025-03-25 09:15:16.062]: Info: Found default monitor by name: sink-sunshine-stereo.monitor
[2025-03-25 09:15:16.091]: Error: Couldn't release NvFBC context from current thread:
[2025-03-25 09:15:16.091]: Info: Screencasting with NvFBC
[2025-03-25 09:15:16.218]: Info: Opus initialized: 48 kHz, 2 channels, 96 kbps (total), LOWDELAY
[2025-03-25 09:15:16.396]: Info: Creating encoder [hevc_nvenc]
[2025-03-25 09:15:16.396]: Info: Color coding: SDR (Rec. 709)
[2025-03-25 09:15:16.396]: Info: Color depth: 8-bit
[2025-03-25 09:15:16.396]: Info: Color range: MPEG
```

Works, thanks!
