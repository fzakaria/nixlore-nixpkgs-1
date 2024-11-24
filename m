From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffmpeg: nv-codec-headers -> nv-codec-headers-9
Date: Sun, 24 Nov 2024 15:23:47 +0000
Message-ID: <358737.patch.573d2c5a7806@nixpkgs.nixlore.dev>
In-Reply-To: <358737@nixpkgs.nixlore.dev>
References: <358737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358737/commits/573d2c5a78068310eceefd6b1f6485939f99c100
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 33cebfb2a9a3..14e14138b823 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -298,7 +298,7 @@
 , libXext
 , libxml2
 , libXv
-, nv-codec-headers
+, nv-codec-headers-9
 , nv-codec-headers-12
 , ocl-icd # OpenCL ICD
 , openal
@@ -757,7 +757,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals withDvdnav [ libdvdnav ]
   ++ optionals withDvdread [ libdvdread ]
   ++ optionals withFdkAac [ fdk_aac ]
-  ++ optionals withNvcodec [ (if (lib.versionAtLeast version "6") then nv-codec-headers-12 else nv-codec-headers) ]
+  ++ optionals withNvcodec [ (if (lib.versionAtLeast version "6") then nv-codec-headers-12 else nv-codec-headers-9) ]
   ++ optionals withFlite [ flite ]
   ++ optionals withFontconfig [ fontconfig ]
   ++ optionals withFreetype [ freetype ]
