From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] methane: 2.0.1 -> 2.1.0
Date: Sat, 23 Nov 2024 10:44:41 +0000
Message-ID: <358388.patch.549cd0553e59@nixpkgs.nixlore.dev>
In-Reply-To: <358388@nixpkgs.nixlore.dev>
References: <358388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358388/commits/549cd0553e59e586491b80ede6babfacc806d98f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c327b0c60d9b807e816c12e9f894244ed03558a3)
---
 pkgs/by-name/me/methane/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/methane/package.nix b/pkgs/by-name/me/methane/package.nix
index 3e41cad96afd..e1590859837f 100644
--- a/pkgs/by-name/me/methane/package.nix
+++ b/pkgs/by-name/me/methane/package.nix
@@ -19,17 +19,18 @@
   libmikmod,
   alsa-lib,
   nix-update-script,
+  libXinerama,
 }:
 
 stdenv.mkDerivation (finalAttrs:{
   pname = "methane";
-  version = "2.0.1";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     repo = "methane";
     owner = "rombust";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-STS2+wfZ8E1jpr0PYQOBQsztxhJU0Dt3IhWBE3sjdWE=";
+    hash = "sha256-rByJqkhYsRuv0gTug+vP2qgkRY8TnX+Qx4/MbAmPTOU=";
   };
 
   nativeBuildInputs = [
@@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs:{
     quesoglc
     clanlib
     libXrender
+    libXinerama
     libmikmod
     alsa-lib
   ];
