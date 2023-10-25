From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel panic when boot.initrd.compressorArgs = [ "-9" ]; for "lz4" compressor
Date: Wed, 25 Oct 2023 23:35:42 +0000
Message-ID: <263215.c1780198944@nixpkgs.nixlore.dev>
In-Reply-To: <263215@nixpkgs.nixlore.dev>
References: <263215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263215#issuecomment-1780198944
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding better compression to the lz4 flags (and possibly to other compressors) would be good

> Compression level, with # being any value from 1 to 12. Higher values trade compression speed for 
> compression ratio. Values above 12 are considered the same as 12. Recommended values are 1 for fast 
> compression (default), and 9 for high compression. Speed/compression trade-off will vary depending on  > data to compress. Decompression speed remains fast at all settings.

For lz4 the decompression speed remains the same(ish)
