From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin hardware acceleration crashes after update
Date: Tue, 03 Dec 2024 16:18:48 +0000
Message-ID: <356535.c2515008540@nixpkgs.nixlore.dev>
In-Reply-To: <356535@nixpkgs.nixlore.dev>
References: <356535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2515008540
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this is only used for OpenCL, couldn't we just use Mesa's rusticl instead?

Compared to the compute-runtime developed by Intel, rusticl is more like an unpolished pet project. It lacks many extensions such as `cl_intel_va_api_media_sharing` which is required by [Jellyfin and FFmpeg](https://github.com/FFmpeg/FFmpeg/blob/56419fd096c55c646fc56d8dde522e32079c907c/libavutil/hwcontext_opencl.c#L1001).
