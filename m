From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Mon, 01 Apr 2024 21:21:14 +0000
Message-ID: <300764.c2030577938@nixpkgs.nixlore.dev>
In-Reply-To: <300764@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#issuecomment-2030577938
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to compile, but:
```
[h264_amf @ 0x1a7b440] DLL libamfrt64.so.1 failed to open
```
I think AMF requires AMDGPU-PRO driver, which is not super usable on NixOS (requires an older kernel and whatnot). :confused: 
https://github.com/NixOS/nixpkgs/blob/127c06803636f1e2c1de2e63bd767cf39f8d6c2c/nixos/modules/hardware/video/amdgpu-pro.nix#L32-L38
