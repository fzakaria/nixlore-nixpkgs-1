From: "joyfulcat" <matyias13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] update to latest version: 6.5.6
Date: Mon, 10 Mar 2025 13:07:56 +0000
Message-ID: <388679.patch.42a1df4a4f4b@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679/commits/42a1df4a4f4b139cac790e23b1338c32ecfb209f
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
index f4c80924331c..f09786c61f8a 100644
--- a/pkgs/by-name/wa/waterfox/package.nix
+++ b/pkgs/by-name/wa/waterfox/package.nix
@@ -45,7 +45,7 @@
 }:
 
 let
-  version = "6.5.4";
+  version = "6.5.6";
 
   desktopItem = makeDesktopItem {
     name = "waterfox";
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://cdn1.waterfox.net/waterfox/releases/${finalAttrs.version}/Linux_x86_64/waterfox-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-1zoUMVGZqI2RtCttf43W1CeWLYoQ0jxnF6x0n0IpLQ0=";
+    hash = "sha256-lODOZQ980Af8mF8Pyd8YZ5ENkBhJwrBEE1KhPGEePUI=";
   };
 
   nativeBuildInputs = [
