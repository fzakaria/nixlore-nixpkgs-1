From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2024-09-27 -> 1.21.1-unstable-2024-12-03
Date: Tue, 10 Dec 2024 16:42:47 +0000
Message-ID: <363976.patch.55812b8325dd@nixpkgs.nixlore.dev>
In-Reply-To: <363976@nixpkgs.nixlore.dev>
References: <363976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363976/commits/55812b8325dd8333284ea20d8c28dd938c70fb73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index c69a99e60566..a81e728970b9 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -49,7 +49,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2024-09-27";
+  version = "1.21.1-unstable-2024-12-03";
 
   nativeBuildInputs = [
     gnu-efi
@@ -67,8 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "3f4f843920afdc1d808a8b20354cf3eca481401a";
-    hash = "sha256-+Zpl8xhiWrnkFVL+DLuV0N9pn6hjw5JxDMxeDmfcNS4=";
+    rev = "24db39fb2983ca83ab5c6ee37cb57a4f7f6f94e6";
+    hash = "sha256-RuJRtrjM2gyPBVAC9FeVDu+CksXY8XiNstLb1/QiUCw=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
