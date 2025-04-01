From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdevelop: 5.5.226 -> 5.5.228
Date: Tue, 01 Apr 2025 11:48:54 +0000
Message-ID: <395153.patch.b7aec6f4c5fc@nixpkgs.nixlore.dev>
In-Reply-To: <395153@nixpkgs.nixlore.dev>
References: <395153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395153/commits/b7aec6f4c5fc4453ec5da167e32ac81bdb854c21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdevelop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
index 08b4444c0ba6..2fae7140e3ba 100644
--- a/pkgs/by-name/gd/gdevelop/package.nix
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -5,14 +5,14 @@
   appimageTools,
 }:
 let
-  version = "5.5.226";
+  version = "5.5.228";
   pname = "gdevelop";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://github.com/4ian/GDevelop/releases/download/v${version}/GDevelop-5-${version}.AppImage";
-        sha256 = "sha256-58P/9QZOpk327gPM/gDLSchmuXpOR5kBf7U8xksFWUQ=";
+        sha256 = "sha256-f6WCyCcMg+QhpFy9Xu4ac7pZ0aLwEe1GVJfsiVOLW0g=";
       }
     else
       throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
