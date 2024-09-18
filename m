From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isocodes: 4.16.0 -> 4.17.0
Date: Wed, 18 Sep 2024 05:59:42 +0000
Message-ID: <342722.patch.e3da86c95438@nixpkgs.nixlore.dev>
In-Reply-To: <342722@nixpkgs.nixlore.dev>
References: <342722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342722/commits/e3da86c954387b2e2b25bcb621608ebaf24be423
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://salsa.debian.org/iso-codes-team/iso-codes/-/compare/v4.16.0...v4.17.0?from_project_id=2957&straight=false
---
 pkgs/development/libraries/iso-codes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/iso-codes/default.nix b/pkgs/development/libraries/iso-codes/default.nix
index 0b9b316f4433..29b0bff5e0ad 100644
--- a/pkgs/development/libraries/iso-codes/default.nix
+++ b/pkgs/development/libraries/iso-codes/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iso-codes";
-  version = "4.16.0";
+  version = "4.17.0";
 
   src = fetchurl {
     url = with finalAttrs; "https://salsa.debian.org/iso-codes-team/iso-codes/-/archive/v${version}/${pname}-v${version}.tar.gz";
-    sha256 = "sha256-fJkPw5oFl1vtsBdeP/Cfw4MEiBX2i0Yqu/BVqAMuZsw=";
+    hash = "sha256-3VyhPbd+xt0cwl9cAYQpCocOwf7SRdjjmgT/NPWQdsM=";
   };
 
   nativeBuildInputs = [ gettext python3 ];
