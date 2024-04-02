From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Tue, 02 Apr 2024 06:41:44 +0000
Message-ID: <300764.c2031191974@nixpkgs.nixlore.dev>
In-Reply-To: <300764@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#issuecomment-2031191974
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think AMF requires AMDGPU-PRO driver, which is not super usable on NixOS (requires an older kernel and whatnot). 😕

According to the release notes of amf there is experimental support for RADV and full support for pro drivers. 

https://github.com/GPUOpen-LibrariesAndSDKs/AMF/releases/tag/v1.4.33
