From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.vrml: 1.0.13 -> 1.0.14
Date: Wed, 19 Feb 2025 05:10:45 +0000
Message-ID: <383247.patch.51bb5c08db62@nixpkgs.nixlore.dev>
In-Reply-To: <383247@nixpkgs.nixlore.dev>
References: <383247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383247/commits/51bb5c08db6220d840f8c994c855660c4c24c175
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/vrml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/vrml/default.nix b/pkgs/development/octave-modules/vrml/default.nix
index a36326ea989a..46760f461877 100644
--- a/pkgs/development/octave-modules/vrml/default.nix
+++ b/pkgs/development/octave-modules/vrml/default.nix
@@ -13,11 +13,11 @@
 
 buildOctavePackage rec {
   pname = "vrml";
-  version = "1.0.13";
+  version = "1.0.14";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "1mx93k150agd27mbzvds13v9z0x36j68hwpdvlvjmcl2fga5fly4";
+    sha256 = "sha256-Vfj0Q2CyOi7CrphZSl10Xv7QxTSvWdGk0Ya+SiewqV4=";
   };
 
   propagatedBuildInputs = [
