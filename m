From: "Manfred Gawlas" <manfredgawlas12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixfmt and maintainers fix
Date: Fri, 14 Feb 2025 14:09:30 +0000
Message-ID: <382059.patch.4597b0d529ee@nixpkgs.nixlore.dev>
In-Reply-To: <382059@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059/commits/4597b0d529eeef31c9fe30f3cb04075187f8b694
X-GitHub-Login: pingponghero12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdftms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
index ac433d57e780..47e60d2709bc 100644
--- a/pkgs/by-name/pd/pdftms/package.nix
+++ b/pkgs/by-name/pd/pdftms/package.nix
@@ -5,10 +5,10 @@
   cmake,
   gnumake,
   gcc,
-  yaml-cpp
+  yaml-cpp,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pdftms";
   version = "1.0.0";
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     description = "PDF TUI Managment System";
     homepage = "https://github.com/pingponghero12/pdftms";
     license = licenses.mit;
-    maintainers = [ maintainers.pingponghero12 ];
+    maintainers = with maintainers; [ pingponghero12 ];
     platforms = platforms.linux;
   };
 }
