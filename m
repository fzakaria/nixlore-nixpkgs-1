From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine nvenc error `Cannot load libcuda.so.1`, defaulting to software encoding
Date: Mon, 03 Feb 2025 01:36:28 +0000
Message-ID: <272221.c2629706605@nixpkgs.nixlore.dev>
In-Reply-To: <272221@nixpkgs.nixlore.dev>
References: <272221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-2629706605
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a sample of the logs:

```
[2025:02:02:18:25:13]: Warning: Attempting to use NVENC without CUDA support. Reverting back to GPU -> RAM -> GPU
[2025:02:02:18:25:13]: Info: /dev/dri/card1 -> nvidia-drm
[2025:02:02:18:25:13]: Info: Found monitor for DRM screencasting
[2025:02:02:18:25:13]: Info: Found connector ID [88]
[2025:02:02:18:25:13]: Info: Found cursor plane [38]
[2025:02:02:18:25:14]: Info: SDR color coding [Rec. 601]
[2025:02:02:18:25:14]: Info: Color depth: 8-bit
[2025:02:02:18:25:14]: Info: Color range: [JPEG]
[2025:02:02:18:25:14]: Error: [AVHWDeviceContext @ 0x3f675100] Cannot load libcuda.so.1
[2025:02:02:18:25:14]: Error: [AVHWDeviceContext @ 0x3f675100] Could not dynamically load CUDA
[2025:02:02:18:25:14]: Error: Failed to create a CUDA device: Operation not permitted
```
