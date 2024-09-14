From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: 0.42.6 -> 0.42.8
Date: Sat, 14 Sep 2024 13:34:46 +0000
Message-ID: <341832.patch.190c37ed2ae3@nixpkgs.nixlore.dev>
In-Reply-To: <341832@nixpkgs.nixlore.dev>
References: <341832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341832/commits/190c37ed2ae3bee99b51382490bb76640ccd9daf
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 65b9fd1e1f00..387681956e51 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "anytype";
-  version = "0.42.6";
+  version = "0.42.8";
   name = "Anytype-${version}";
   src = fetchurl {
     url = "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
-    hash = "sha256-ubYk3CsdaUW4AtMYskmFunznUAVcBdbJh4dyGgSs1Io=";
+    hash = "sha256-MIPKfwIZQah6K+WOQZsTpVcOrws+f4oVa7BoW29K5BA=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in appimageTools.wrapType2 {
