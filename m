From: "myypo" <nikirsmcgl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgres-lsp: 0.5.0 -> 0.6.0
Date: Wed, 23 Apr 2025 18:32:56 +0000
Message-ID: <401192.patch.25499d19550e@nixpkgs.nixlore.dev>
In-Reply-To: <401192@nixpkgs.nixlore.dev>
References: <401192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401192/commits/25499d19550e3828177e893292b79be8bb4d4fa6
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postgres-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postgres-lsp/package.nix b/pkgs/by-name/po/postgres-lsp/package.nix
index be8814b96a81..20d486ca3cd7 100644
--- a/pkgs/by-name/po/postgres-lsp/package.nix
+++ b/pkgs/by-name/po/postgres-lsp/package.nix
@@ -5,13 +5,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "postgres-lsp";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "supabase-community";
     repo = "postgres-language-server";
     tag = finalAttrs.version;
-    hash = "sha256-JRCuqJvC+OBdYe2JORwOfghr7smVLsROwrhk5H+SSkc=";
+    hash = "sha256-PL8irQ3R8m//BbtTjODBrBcG/bAdK+t6GZGAj0PkJwE=";
     fetchSubmodules = true;
   };
 
