From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhdhomerun: 20231214 -> 20250506
Date: Thu, 08 May 2025 01:02:10 +0000
Message-ID: <405104.patch.672d8bd3146f@nixpkgs.nixlore.dev>
In-Reply-To: <405104@nixpkgs.nixlore.dev>
References: <405104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405104/commits/672d8bd3146fca1e8ba998f8eba7adada7e46d81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhdhomerun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhdhomerun/package.nix b/pkgs/by-name/li/libhdhomerun/package.nix
index 8a1859d7a9fa..1c9597f2df48 100644
--- a/pkgs/by-name/li/libhdhomerun/package.nix
+++ b/pkgs/by-name/li/libhdhomerun/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libhdhomerun";
-  version = "20231214";
+  version = "20250506";
 
   src = fetchurl {
     url = "https://download.silicondust.com/hdhomerun/libhdhomerun_${version}.tgz";
-    hash = "sha256-VSoQLoqiq8xBYJDewvb4DaWfl/kfV5aOnp17PcAF268=";
+    hash = "sha256-h5sbxHbJuT537igKhPwRV+fMR9Q+2cg5jYiorF81wDQ=";
   };
 
   patches = [
