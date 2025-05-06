From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] Update pkgs/by-name/do/doas-keepenv/package.nix
Date: Tue, 06 May 2025 17:25:38 +0000
Message-ID: <404690.patch.fe08768507ac@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/fe08768507acd552d14d0a812d6297734219c2cf
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
---
 pkgs/by-name/do/doas-keepenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index 63c38181b6e8..c447ebf7b962 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     # don't add doas to path, 'cause we need the wrapper to funtion
   '';
 
-  meta = with lib; {
+  meta = {
     description = "A bash script for running the doas command with keeping environment variables";
     homepage = "https://github.com/stas-badzi/doas-keepenv";
     mainProgram = "doas-keepenv";
