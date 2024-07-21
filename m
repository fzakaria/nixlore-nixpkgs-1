From: "Jan Kremer" <mail@jankremer.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier-plugin-go-template: fix package declaration
Date: Sun, 21 Jul 2024 10:57:51 +0000
Message-ID: <328886.patch.1a5b97dc8280@nixpkgs.nixlore.dev>
In-Reply-To: <328886@nixpkgs.nixlore.dev>
References: <328886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328886/commits/1a5b97dc8280cf9648e63d97cb5a6cef0496baaf
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier-plugin-go-template/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
index 162c343e7ef5..79161f56c481 100644
--- a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
+++ b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
@@ -17,8 +17,6 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-PpJnVZFRxpUHux2jIBDtyBS4qNo6IJY4kwTAq6stEVQ=";
 
-  dontNpmBuild = true;
-
   meta = {
     description = "Fixes prettier formatting for go templates";
     mainProgram = "prettier-plugin-go-template";
