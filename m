From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.rtl8189fs: 2024-01-22 -> 2025-05-04
Date: Sun, 11 May 2025 16:43:08 +0000
Message-ID: <406218.patch.e306b1d359f0@nixpkgs.nixlore.dev>
In-Reply-To: <406218@nixpkgs.nixlore.dev>
References: <406218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406218/commits/e306b1d359f0d810dc2df286a40b5b18fb9a92f4
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/jwrdegoede/rtl8189ES_linux/compare/5d523593f41c0b8d723c6aa86b217ee1d0965786...06e89edce6817616d963414825dccf87094a7e54
---
 pkgs/os-specific/linux/rtl8189fs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8189fs/default.nix b/pkgs/os-specific/linux/rtl8189fs/default.nix
index 520d4feeaee6..c64ab3513bbd 100644
--- a/pkgs/os-specific/linux/rtl8189fs/default.nix
+++ b/pkgs/os-specific/linux/rtl8189fs/default.nix
@@ -8,13 +8,13 @@
 # rtl8189fs is a branch of the rtl8189es driver
 rtl8189es.overrideAttrs (drv: rec {
   name = "rtl8189fs-${kernel.version}-${version}";
-  version = "2024-01-22";
+  version = "2025-05-04";
 
   src = fetchFromGitHub {
     owner = "jwrdegoede";
     repo = "rtl8189ES_linux";
-    rev = "5d523593f41c0b8d723c6aa86b217ee1d0965786";
-    sha256 = "sha256-pziaUM6XfF4Tt9yfWUnLUiTw+sw6uZrr1HcaXdRQ31E=";
+    rev = "06e89edce6817616d963414825dccf87094a7e54";
+    sha256 = "sha256-W+gBpK17PmF8BdmBoUHPX7hZoSNOyGe3W1NypR8bc6A=";
   };
 
   meta = with lib; {
