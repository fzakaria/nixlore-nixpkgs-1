From: "Hannes" <h@nnes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use git tag instead of rev
Date: Thu, 16 Jan 2025 03:06:54 +0000
Message-ID: <374206.patch.e2f645971d75@nixpkgs.nixlore.dev>
In-Reply-To: <374206@nixpkgs.nixlore.dev>
References: <374206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374206/commits/e2f645971d75dece272d9cba8c8b8eecc39bb867
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/js/json-sort-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/json-sort-cli/package.nix b/pkgs/by-name/js/json-sort-cli/package.nix
index 16b8ce35bcb0..fdca8261575f 100644
--- a/pkgs/by-name/js/json-sort-cli/package.nix
+++ b/pkgs/by-name/js/json-sort-cli/package.nix
@@ -13,7 +13,7 @@ buildNpmPackage rec {
   src = fetchFromGitHub {
     owner = "tillig";
     repo = "json-sort-cli";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-h7RlAFSb2pFolkd+0M5tddPxM5RgZJtNLLAoTuYNdIQ=";
   };
 
