From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.extlib: 1.7.9 -> 1.8.0
Date: Wed, 18 Sep 2024 13:31:28 +0000
Message-ID: <342801.patch.3029dc4d432e@nixpkgs.nixlore.dev>
In-Reply-To: <342801@nixpkgs.nixlore.dev>
References: <342801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342801/commits/3029dc4d432e09b82466c15caef11de682cc77c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/extlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/extlib/default.nix b/pkgs/development/ocaml-modules/extlib/default.nix
index cd9f6d9b86ce..62e1f19606e9 100644
--- a/pkgs/development/ocaml-modules/extlib/default.nix
+++ b/pkgs/development/ocaml-modules/extlib/default.nix
@@ -2,13 +2,13 @@
 
 buildDunePackage rec {
   pname = "extlib";
-  version = "1.7.9";
+  version = "1.8.0";
 
   minimalOCamlVersion = "4.02";
 
   src = fetchurl {
     url = "https://ygrek.org/p/release/ocaml-${pname}/${pname}-${version}.tar.gz";
-    hash = "sha512-I4asafA36lIINcBiTTmun7/+Q6ILGOJH3gMiMu1vQZ1me1PSMUxvVtxx02i/C2IBpWwvPypb39kzdmxabLmHaA==";
+    hash = "sha512-3t0rtKY/LfnkUdvmrt4Y2HNImoZ19I3tCRMfKvTQDb6uzIdQA5suT6y59fmxsBxreszTkr+KxaPyyAFWLOXE7g==";
   };
 
   nativeBuildInputs = [ cppo ];
