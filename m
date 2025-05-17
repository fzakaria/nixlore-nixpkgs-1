From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau-lsp: 1.46.0 -> 1.47.0
Date: Sat, 17 May 2025 15:15:18 +0000
Message-ID: <408013.patch.57c69d2b5b71@nixpkgs.nixlore.dev>
In-Reply-To: <408013@nixpkgs.nixlore.dev>
References: <408013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408013/commits/57c69d2b5b719035ac2a1147f32e9c49d817f47c
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JohnnyMorganz/luau-lsp/compare/refs/tags/1.46.0...refs/tags/1.47.0

Changelog: https://github.com/JohnnyMorganz/luau-lsp/blob/1.47.0/CHANGELOG.md
---
 pkgs/by-name/lu/luau-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
index 1b9f35d8c1e6..aa43da2dff41 100644
--- a/pkgs/by-name/lu/luau-lsp/package.nix
+++ b/pkgs/by-name/lu/luau-lsp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau-lsp";
-  version = "1.46.0";
+  version = "1.47.0";
 
   src = fetchFromGitHub {
     owner = "JohnnyMorganz";
     repo = "luau-lsp";
     tag = finalAttrs.version;
-    hash = "sha256-UlZ+v202E2daRsV3KBK2WD3NaXcIbhIFL32DZjZ/eus=";
+    hash = "sha256-/LJCLH94Egk7FvsarsMimIyehE3T9tgMz7SK6vf+BDg=";
     fetchSubmodules = true;
   };
 
