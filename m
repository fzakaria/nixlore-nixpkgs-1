From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libassuan: 2.5.7 -> 3.0.1
Date: Wed, 19 Jun 2024 21:51:58 +0000
Message-ID: <321122.patch.a018b3c37d53@nixpkgs.nixlore.dev>
In-Reply-To: <321122@nixpkgs.nixlore.dev>
References: <321122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321122/commits/a018b3c37d5358df77b477be3e18522e4418012e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libassuan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libassuan/default.nix b/pkgs/development/libraries/libassuan/default.nix
index 9998bfdceb7b..d7bf7a8c68d7 100644
--- a/pkgs/development/libraries/libassuan/default.nix
+++ b/pkgs/development/libraries/libassuan/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libassuan";
-  version = "2.5.7";
+  version = "3.0.1";
 
   src = fetchurl {
     url = "mirror://gnupg/${pname}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-AQMIH/wng4ouUEeRU8oQXoc9PWXYqVkygunJTH5q+3Y=";
+    sha256 = "sha256-yPD0LmED3qSxpqSDy1VmVOlzAsdGUwj1g2N3j5XxlLE=";
   };
 
   outputs = [ "out" "dev" "info" ];
