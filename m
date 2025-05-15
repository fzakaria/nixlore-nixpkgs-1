From: "aMOPel" <36712072+aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] Update doc/languages-frameworks/javascript.section.md
Date: Thu, 15 May 2025 19:12:12 +0000
Message-ID: <407434.patch.d1e5782bba10@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/d1e5782bba102e9bb3aecb28800b26b7a25dcfb8
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin@gagarin.work>
---
 doc/languages-frameworks/javascript.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index cbefcafb426a..bea269a50eff 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -881,7 +881,7 @@ stdenv.mkDerivation (finalAttrs: {
 
 ### buildDenoPackage {#javascript-buildDenoPackage}
 
-`buildDenoPackage` allows you to package Deno-based projects in Nixpkgs without the use of an auto-generated dependencies file (as used in [node2nix](#javascript-node2nix)).
+`buildDenoPackage` allows you to package [Deno](https://deno.com/) projects in Nixpkgs without the use of an auto-generated dependencies file (as used in [node2nix](#javascript-node2nix)).
 It works by utilizing Deno's cache functionality -- creating a reproducible cache that contains the dependencies of a project, and pointing Deno to it.
 
 #### buildDenoDeps {#javascript-buildDenoPackage-buildDenoDeps}
