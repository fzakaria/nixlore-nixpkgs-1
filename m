From: "imrying" <philiprying@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] not working bug
Date: Sun, 29 Oct 2023 10:31:52 +0000
Message-ID: <264148.patch.44ba2bae25b2@nixpkgs.nixlore.dev>
In-Reply-To: <264148@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148/commits/44ba2bae25b29e1885187e1519e722d8e8b5b32e
X-GitHub-Login: imrying
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/dlang-dfmt/mkDub.nix           | 38 +++++++++----------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix b/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
index db661d72c22c..2466d5062ee3 100644
--- a/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
+++ b/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
@@ -1,26 +1,26 @@
-# { lib
-# , stdenv
-# , dtools
-# , dmd 
-# , dcompiler ? dmd
-# , dub 
-# , fetchgit
-# , removeReferencesTo
-# }:
-
-
-{ pkgs ? import <nixpkgs> { }
-, stdenv ? pkgs.stdenv
-, lib ? pkgs.lib
-, dtools ? pkgs.dtools or pkgs.rdmd
-, dmd ? pkgs.dmd
+{ lib
+, stdenv
+, dtools
+, dmd 
 , dcompiler ? dmd
-, dub ? pkgs.dub 
-, fetchgit ? pkgs.fetchgit
-, removeReferencesTo ? pkgs.removeReferencesTo
+, dub 
+, fetchgit
+, removeReferencesTo
 }:
 
 
+# { pkgs ? import <nixpkgs> { }
+# , stdenv ? pkgs.stdenv
+# , lib ? pkgs.lib
+# , dtools ? pkgs.dtools or pkgs.rdmd
+# , dmd ? pkgs.dmd
+# , dcompiler ? dmd
+# , dub ? pkgs.dub 
+# , fetchgit ? pkgs.fetchgit
+# , removeReferencesTo ? pkgs.removeReferencesTo
+# }:
+
+
 
 let
   # Filter function to remove the .dub package folder from src
