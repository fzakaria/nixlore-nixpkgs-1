From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] antora: sort entries
Date: Sun, 04 Aug 2024 22:01:28 +0000
Message-ID: <332341.patch.915e1b9a5d6b@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341/commits/915e1b9a5d6bc7f7643b86ebb90f8182d823d2d5
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/pull/332341
---
 pkgs/by-name/an/antora/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
index ffb304b9dc6f..3aec77b2e192 100644
--- a/pkgs/by-name/an/antora/package.nix
+++ b/pkgs/by-name/an/antora/package.nix
@@ -1,7 +1,7 @@
 {
-  lib,
   buildNpmPackage,
   fetchFromGitLab,
+  lib,
 }:
 
 buildNpmPackage rec {
@@ -30,9 +30,9 @@ buildNpmPackage rec {
 
   meta = with lib; {
     description = "Modular documentation site generator. Designed for users of Asciidoctor";
-    mainProgram = "antora";
     homepage = "https://antora.org";
     license = licenses.mpl20;
+    mainProgram = "antora";
     maintainers = [ maintainers.ehllie ];
   };
 }
