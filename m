From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] ffmpeg: enable chromaprint
Date: Sun, 10 Nov 2024 10:11:07 +0000
Message-ID: <354958.patch.58216328372e@nixpkgs.nixlore.dev>
In-Reply-To: <354958@nixpkgs.nixlore.dev>
References: <354958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354958/commits/58216328372ef9d9761e655b27abfb5afef2e9cf
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/p9pnzdynjr2g6rxgrbinljsxanzc5vh5-ffmpeg-7.1-bin	 795740304
/nix/store/h024lrwfsy1kk4snnws98wbkrd8qs559-ffmpeg-7.1-bin	 795915280
---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 7a75e9cc07fb..01eceba76d02 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -46,7 +46,7 @@
 , withCaca ? withFullDeps # Textual display (ASCII art)
 , withCdio ? withFullDeps && withGPL # Audio CD grabbing
 , withCelt ? withHeadlessDeps # CELT decoder
-, withChromaprint ? withFullDeps # Audio fingerprinting
+, withChromaprint ? withSmallDeps # Audio fingerprinting
 , withCodec2 ? withFullDeps # codec2 en/decoding
 , withCuda ? withFullDeps && withNvcodec
 , withCudaLLVM ? withFullDeps
