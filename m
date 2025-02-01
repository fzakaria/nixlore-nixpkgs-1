From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] swi-prolog: 9.2.7 -> 9.2.9
Date: Sat, 01 Feb 2025 08:20:59 +0000
Message-ID: <378470.patch.30c97dac1760@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/30c97dac1760c10aebbff1bba5a79fee68f24b7d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swi-prolog/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
index 4517a25b7444..62d0a2b188e3 100644
--- a/pkgs/development/compilers/swi-prolog/default.nix
+++ b/pkgs/development/compilers/swi-prolog/default.nix
@@ -35,7 +35,6 @@
   libyaml,
 
   withGui ? false,
-  libX11,
   libXpm,
   libXext,
   libXft,
@@ -80,7 +79,7 @@
 
 let
   # minorVersion is even for stable, odd for unstable
-  version = "9.2.7";
+  version = "9.2.9";
 
   # This package provides several with* options, which replaces the old extraLibraries option.
   # This error should help users that still use this option find their way to these flags.
@@ -127,8 +126,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "SWI-Prolog";
     repo = "swipl";
-    rev = "V${version}";
-    hash = "sha256-O9ogltcbBST111FA85jEVW6jGOLJSt/5PeBABtMu2Ws=";
+    tag = "V${version}";
+    hash = "sha256-M0stUwiD3Auz5OsmgVJFWg2RAswu42UUp8bafqZOC7A=";
     fetchSubmodules = true;
   };
 
