From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] libodb: 2.5.0-b.25 -> 2.5.0-b.27
Date: Sat, 13 Jul 2024 23:25:32 +0000
Message-ID: <326951.patch.46d4396c678c@nixpkgs.nixlore.dev>
In-Reply-To: <326951@nixpkgs.nixlore.dev>
References: <326951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326951/commits/46d4396c678cb66e7f5bf1afa18b99a76045fd83
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.codesynthesis.com/cgit/odb/libodb/tree/NEWS
---
 pkgs/development/libraries/libodb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libodb/default.nix b/pkgs/development/libraries/libodb/default.nix
index c016fc657d6f..b83e4d5c6816 100644
--- a/pkgs/development/libraries/libodb/default.nix
+++ b/pkgs/development/libraries/libodb/default.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "libodb";
-  version = "2.5.0-b.25";
+  version = "2.5.0-b.27";
 
   outputs = [ "out" "dev" "doc" ];
 
   src = fetchurl {
     url = "https://pkg.cppget.org/1/beta/odb/libodb-${version}.tar.gz";
-    hash = "sha256-G634kVRbgwfBmIh8QqUclr/xvY3o0ouVmp/jxJrHzcs=";
+    hash = "sha256-04Et/wHYsWvJPLlcL0J2iOPV2SBFC6J32EleGw38K2Q=";
   };
 
   nativeBuildInputs = [ build2 ];
