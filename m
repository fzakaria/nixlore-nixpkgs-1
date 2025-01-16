From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsoup_3: 3.6.3 -> 3.6.4
Date: Thu, 16 Jan 2025 06:30:46 +0000
Message-ID: <374233.patch.bee8b40675c1@nixpkgs.nixlore.dev>
In-Reply-To: <374233@nixpkgs.nixlore.dev>
References: <374233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374233/commits/bee8b40675c1707b7996725d9d7c4efc6100d789
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.gnome.org/GNOME/libsoup/-/blob/3.6.4/NEWS?ref_type=tags
Diff: https://gitlab.gnome.org/GNOME/libsoup/-/compare/3.6.3...3.6.4

We explicitly disabled pkcs11_tests and do not run any tests.
---
 pkgs/development/libraries/libsoup/3.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index f343b42245f7..7ab96d085c36 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libsoup";
-  version = "3.6.3";
+  version = "3.6.4";
 
   outputs = [
     "out"
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-oNhKsHvRaLMX0xmw3EDIswG0VD+6LsQvpzORSyCBr70=";
+    hash = "sha256-m1THb1J2sFvryvK2wqFBoYj8e7HQYk7aJZ2sE6ZmXIo=";
   };
 
   depsBuildBuild = [
