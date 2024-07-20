From: "Jan Kremer" <mail@jankremer.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prettier-plugin-go-template: fix package
Date: Sat, 20 Jul 2024 12:26:17 +0000
Message-ID: <328654.patch.44bd657abb32@nixpkgs.nixlore.dev>
In-Reply-To: <328654@nixpkgs.nixlore.dev>
References: <328654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328654/commits/44bd657abb3243621c6667bfd5593e1026b5b558
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier-plugin-go-template/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
index 162c343e7ef5..8578d0a0a137 100644
--- a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
+++ b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
@@ -17,11 +17,8 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-PpJnVZFRxpUHux2jIBDtyBS4qNo6IJY4kwTAq6stEVQ=";
 
-  dontNpmBuild = true;
-
   meta = {
     description = "Fixes prettier formatting for go templates";
-    mainProgram = "prettier-plugin-go-template";
     homepage = "https://github.com/NiklasPor/prettier-plugin-go-template";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jukremer ];
