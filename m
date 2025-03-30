From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: 2.13.6 -> 2.14.0
Date: Sun, 30 Mar 2025 04:19:17 +0000
Message-ID: <394517.patch.4f22f8ede2ce@nixpkgs.nixlore.dev>
In-Reply-To: <394517@nixpkgs.nixlore.dev>
References: <394517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394517/commits/4f22f8ede2ce5881c2cb605eb305d621d6026493
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.gnome.org/t/libxml2-2-13-7-released/28021
https://discourse.gnome.org/t/libxml2-2-14-0-released/28025

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/libraries/libxml2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 021d30a84346..dfd1b9ad8169 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -31,7 +31,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxml2";
-  version = "2.13.6";
+  version = "2.14.0";
 
   outputs =
     [
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor finalAttrs.version}/libxml2-${finalAttrs.version}.tar.xz";
-    hash = "sha256-9FNIAwdSSWj3oE7GXmTyqDqCWXO80mCi52kb6CrnDJY=";
+    hash = "sha256-Pi7YnYHSEDItcLNUYBZtTqKF5bsBdXaXKh12oJYxmFw=";
   };
 
   strictDeps = true;
