From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_libgedit-tepl:_6.11.0_=E2=86=92_6.12.0?=
Date: Sun, 08 Dec 2024 12:53:35 +0000
Message-ID: <363201.patch.f3a4513ef445@nixpkgs.nixlore.dev>
In-Reply-To: <363201@nixpkgs.nixlore.dev>
References: <363201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363201/commits/f3a4513ef4457c6cdd8a3af34cf4f1f413ae639c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/libgedit-tepl/-/compare/6.11.0...6.12.0
---
 pkgs/by-name/li/libgedit-tepl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgedit-tepl/package.nix b/pkgs/by-name/li/libgedit-tepl/package.nix
index c3cebb631f17..4508b25869f3 100644
--- a/pkgs/by-name/li/libgedit-tepl/package.nix
+++ b/pkgs/by-name/li/libgedit-tepl/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libgedit-tepl";
-  version = "6.11.0";
+  version = "6.12.0";
 
   outputs = [ "out" "dev" "devdoc" ];
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     owner = "gedit";
     repo = "libgedit-tepl";
     rev = version;
-    hash = "sha256-8y3EQZKYRcx2ocG7aR7tGBCE/68yPdrBcPNm6O2lM4c=";
+    hash = "sha256-s3b7wj6b2SM0+i0vXUDDhnspgPcsRAsA5kLblh0orJE=";
   };
 
   strictDeps = true;
