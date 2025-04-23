From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polypane: 23.1.1 -> 24.0.2
Date: Wed, 23 Apr 2025 13:29:03 +0000
Message-ID: <401124.patch.def7a033a0d9@nixpkgs.nixlore.dev>
In-Reply-To: <401124@nixpkgs.nixlore.dev>
References: <401124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401124/commits/def7a033a0d9ad0a243e4ca08d8b7880884e107e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polypane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polypane/package.nix b/pkgs/by-name/po/polypane/package.nix
index cd7b185f2739..f8446111cc8d 100644
--- a/pkgs/by-name/po/polypane/package.nix
+++ b/pkgs/by-name/po/polypane/package.nix
@@ -6,12 +6,12 @@
 
 let
   pname = "polypane";
-  version = "23.1.1";
+  version = "24.0.2";
 
   src = fetchurl {
     url = "https://github.com/firstversionist/${pname}/releases/download/v${version}/${pname}-${version}.AppImage";
     name = "${pname}-${version}.AppImage";
-    sha256 = "sha256-TG2U++/DiDQMBYGbo6KOz12iwNHjOiUUUpkaG8BpamE=";
+    sha256 = "sha256-iO2589e2L1q5xEoIvSUV8QBpn/uHp/FBLMFeXDgIdVY=";
   };
 
   appimageContents = appimageTools.extractType2 {
