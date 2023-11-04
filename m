From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wvkbd: 0.14.1 -> 0.14.3
Date: Sat, 04 Nov 2023 18:43:20 +0000
Message-ID: <265499.patch.109ee7748b7d@nixpkgs.nixlore.dev>
In-Reply-To: <265499@nixpkgs.nixlore.dev>
References: <265499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265499/commits/109ee7748b7d70d1fd948cdd2c778f0507f4b4d9
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/wvkbd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/accessibility/wvkbd/default.nix b/pkgs/applications/accessibility/wvkbd/default.nix
index 73900262c5de..2d706b4204ce 100644
--- a/pkgs/applications/accessibility/wvkbd/default.nix
+++ b/pkgs/applications/accessibility/wvkbd/default.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "wvkbd";
-  version = "0.14.1";
+  version = "0.14.3";
 
   src = fetchFromGitHub {
     owner = "jjsullivan5196";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-a1VOSLpvSKiEkR73V/Q3Es9irueDihMKcQvO9alPCqo=";
+    sha256 = "sha256-U4xq9FY2uZlnBwm8Se1wReU1c1RAJMx6FIoD0D2BlM4=";
   };
 
   postPatch = ''
