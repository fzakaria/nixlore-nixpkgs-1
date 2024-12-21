From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2024-12-03 -> 1.21.1-unstable-2024-12-18
Date: Sat, 21 Dec 2024 16:37:13 +0000
Message-ID: <367155.patch.6c3ae12a455d@nixpkgs.nixlore.dev>
In-Reply-To: <367155@nixpkgs.nixlore.dev>
References: <367155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367155/commits/6c3ae12a455d2145cbb9424d799cbbb003690dfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index a81e728970b9..2a1618da34ae 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -49,7 +49,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2024-12-03";
+  version = "1.21.1-unstable-2024-12-18";
 
   nativeBuildInputs = [
     gnu-efi
@@ -67,8 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "24db39fb2983ca83ab5c6ee37cb57a4f7f6f94e6";
-    hash = "sha256-RuJRtrjM2gyPBVAC9FeVDu+CksXY8XiNstLb1/QiUCw=";
+    rev = "83ba34076ad4ca79be81a71f25303b340c60e7b8";
+    hash = "sha256-nzAU9ZaUa+D6tBv2mq8mXRGCY7dDeSURPVUjJ1Jy7Vg=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
