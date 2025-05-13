From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau-lsp: 1.45.0 -> 1.46.0
Date: Tue, 13 May 2025 20:32:03 +0000
Message-ID: <406857.patch.ce73cfc733a7@nixpkgs.nixlore.dev>
In-Reply-To: <406857@nixpkgs.nixlore.dev>
References: <406857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406857/commits/ce73cfc733a72e6b707ddce82849336c2e091866
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JohnnyMorganz/luau-lsp/compare/refs/tags/1.45.0...refs/tags/1.46.0

Changelog: https://github.com/JohnnyMorganz/luau-lsp/blob/1.46.0/CHANGELOG.md
---
 pkgs/by-name/lu/luau-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
index 535357f6d2b6..1b9f35d8c1e6 100644
--- a/pkgs/by-name/lu/luau-lsp/package.nix
+++ b/pkgs/by-name/lu/luau-lsp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau-lsp";
-  version = "1.45.0";
+  version = "1.46.0";
 
   src = fetchFromGitHub {
     owner = "JohnnyMorganz";
     repo = "luau-lsp";
     tag = finalAttrs.version;
-    hash = "sha256-OJAjTy0vTRb43TTiPeXafWq4kjIpnDXoTprVzbMnaWQ=";
+    hash = "sha256-UlZ+v202E2daRsV3KBK2WD3NaXcIbhIFL32DZjZ/eus=";
     fetchSubmodules = true;
   };
 
