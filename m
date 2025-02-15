From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/md/mdx-language-server/package.nix
Date: Sat, 15 Feb 2025 02:59:30 +0000
Message-ID: <382210.patch.c71c353f8f61@nixpkgs.nixlore.dev>
In-Reply-To: <382210@nixpkgs.nixlore.dev>
References: <382210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382210/commits/c71c353f8f61f196b9b9336980854c11484fd7ab
X-GitHub-Login: Thao-Tran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdx-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdx-language-server/package.nix b/pkgs/by-name/md/mdx-language-server/package.nix
index b9ff180a4d4f..819ee95df507 100644
--- a/pkgs/by-name/md/mdx-language-server/package.nix
+++ b/pkgs/by-name/md/mdx-language-server/package.nix
@@ -23,7 +23,7 @@ buildNpmPackage rec {
   dontNpmBuild = true;
 
   meta = {
-    description = "A language server for MDX.";
+    description = "Language server for MDX";
     homepage = "https://github.com/mdx-js/mdx-analyzer/tree/main/packages/language-server";
     changelog = "https://github.com/mdx-js/mdx-analyzer/blob/@mdx-js/language-server@${version}/packages/language-server/CHANGELOG.md";
     license = lib.licenses.mit;
