From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] fllog: fix cross / strictDeps build
Date: Thu, 02 Jan 2025 14:38:40 +0000
Message-ID: <370256.patch.3422fb581d03@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/3422fb581d03e075d741712357f02235883afc49
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fllog/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fllog/package.nix b/pkgs/by-name/fl/fllog/package.nix
index 00d3de60d783..f69b5aa0cfb3 100644
--- a/pkgs/by-name/fl/fllog/package.nix
+++ b/pkgs/by-name/fl/fllog/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    fltk13 # fltk-config
     pkg-config
   ];
 
