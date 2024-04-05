From: "Kamilla Ova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apache-flex-sdk: fix broken links
Date: Fri, 05 Apr 2024 15:51:39 +0000
Message-ID: <301873.patch.6d5cb40d453f@nixpkgs.nixlore.dev>
In-Reply-To: <301873@nixpkgs.nixlore.dev>
References: <301873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301873/commits/6d5cb40d453ff20e14daa68853680c6f687ad690
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/apache-flex-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/apache-flex-sdk/default.nix b/pkgs/development/compilers/apache-flex-sdk/default.nix
index 527b800551eb..09a99eaf0459 100644
--- a/pkgs/development/compilers/apache-flex-sdk/default.nix
+++ b/pkgs/development/compilers/apache-flex-sdk/default.nix
@@ -3,7 +3,7 @@
 let
   playerglobal_ver = "27.0";
   playerglobal = fetchurl {
-    url = "https://fpdownload.macromedia.com/get/flashplayer/updaters/27/playerglobal27_0.swc";
+    url = "https://archive.org/download/playerglobal27_0.swc/playerglobal27_0.swc";
     sha256 = "0qw2bgls8qsmp80j8vpd4c7s0c8anlrk0ac8z42w89bajcdbwk2f";
   };
 in stdenv.mkDerivation rec {
