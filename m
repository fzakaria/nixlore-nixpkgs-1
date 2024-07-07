From: "Jan Kremer" <mail@jankremer.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prettier-plugin-go-template: add mainProgram
Date: Sun, 07 Jul 2024 16:42:12 +0000
Message-ID: <325309.patch.e9187ce605e2@nixpkgs.nixlore.dev>
In-Reply-To: <325309@nixpkgs.nixlore.dev>
References: <325309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325309/commits/e9187ce605e23f207f89ee422b4045eeb6390cac
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier-plugin-go-template/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
index 6f702278dd59..f1c75040da41 100644
--- a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
+++ b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
@@ -20,6 +20,7 @@ buildNpmPackage rec {
 
   meta = {
     description = "Fixes prettier formatting for go templates";
+    mainProgram = "prettier-plugin-go-template";
     homepage = "https://github.com/NiklasPor/prettier-plugin-go-template";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jukremer ];
