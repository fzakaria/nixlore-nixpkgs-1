From: "Kilgarragh" <126100118+Kilgarragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Update pkgs/applications/video/dm-media-converter/default.nix
Date: Wed, 15 Jan 2025 03:03:03 +0000
Message-ID: <373921.patch.0e12920514d3@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/0e12920514d36eb9189fa7246b4776bcdecc64dd
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/applications/video/dm-media-converter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/dm-media-converter/default.nix b/pkgs/applications/video/dm-media-converter/default.nix
index d4914949ce41..b85f7ca93d43 100644
--- a/pkgs/applications/video/dm-media-converter/default.nix
+++ b/pkgs/applications/video/dm-media-converter/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
     libX11
     ffmpeg
     qtbase
+    numactl
   ];
 
   sourceRoot = ".";
