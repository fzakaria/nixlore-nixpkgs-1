From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] w_scan2: 1.0.15 -> 1.0.16
Date: Tue, 11 Feb 2025 15:48:38 +0000
Message-ID: <381204.patch.fea02b40e876@nixpkgs.nixlore.dev>
In-Reply-To: <381204@nixpkgs.nixlore.dev>
References: <381204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381204/commits/fea02b40e876e57381e679280b5caf1a39bd469e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w_/w_scan2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/w_/w_scan2/package.nix b/pkgs/by-name/w_/w_scan2/package.nix
index d852059bc19e..0554e20d92b3 100644
--- a/pkgs/by-name/w_/w_scan2/package.nix
+++ b/pkgs/by-name/w_/w_scan2/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "w_scan2";
-  version = "1.0.15";
+  version = "1.0.16";
 
   src = fetchFromGitHub {
     owner = "stefantalpalaru";
     repo = "w_scan2";
     rev = version;
-    hash = "sha256-ToD02W9H9HqddhpZsQm2Uzy/cVtv4KnfYmpCl2KEGSY=";
+    hash = "sha256-8yFK2BnlrRBnQhsuy3Dh+oBH8Ainr6mLdRTqOSqY2FA=";
   };
 
   meta = {
