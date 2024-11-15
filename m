From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monetdb: 11.51.3 -> 11.51.5
Date: Fri, 15 Nov 2024 20:08:17 +0000
Message-ID: <356266.patch.805f2a140a28@nixpkgs.nixlore.dev>
In-Reply-To: <356266@nixpkgs.nixlore.dev>
References: <356266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356266/commits/805f2a140a282dc7294e19a431bd0af6c2a6fa9a
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monetdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monetdb/package.nix b/pkgs/by-name/mo/monetdb/package.nix
index deb1f13f48c4..a5ffed064412 100644
--- a/pkgs/by-name/mo/monetdb/package.nix
+++ b/pkgs/by-name/mo/monetdb/package.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monetdb";
-  version = "11.51.3";
+  version = "11.51.5";
 
   src = fetchurl {
     url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-ql6J4e62sL/g6s6cr2xMoxmlsLyovapaGtpcQIZ9tOU=";
+    hash = "sha256-+GN20/quE1mXnper0ORER0UNk3n727gfpu63vYiOIfk=";
   };
 
   nativeBuildInputs = [ bison cmake python3 ];
