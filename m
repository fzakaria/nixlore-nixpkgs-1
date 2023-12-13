From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cheat: 4.4.0 -> 4.4.1
Date: Wed, 13 Dec 2023 14:49:07 +0000
Message-ID: <273992.patch.2ec9140b961e@nixpkgs.nixlore.dev>
In-Reply-To: <273992@nixpkgs.nixlore.dev>
References: <273992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273992/commits/2ec9140b961e7a6ce09cda5b5dcb2cf743b74bc2
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cheat/cheat/compare/4.4.0...4.4.1
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/applications/misc/cheat/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/cheat/default.nix b/pkgs/applications/misc/cheat/default.nix
index 1b85a1ec65fe..56efe1354a3a 100644
--- a/pkgs/applications/misc/cheat/default.nix
+++ b/pkgs/applications/misc/cheat/default.nix
@@ -3,13 +3,13 @@
 
 buildGoModule rec {
   pname = "cheat";
-  version = "4.4.0";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
     owner = "cheat";
     repo = "cheat";
     rev = version;
-    sha256 = "sha256-lEMwPGXvgI8wtXska9ngAy9R2tr41Jq5yO6xQk9V5n4=";
+    hash = "sha256-n6i7n5skACra4tm+kGM+jk6UwP1Wcb1GuJdiYc95Emg=";
   };
 
   subPackages = [ "cmd/cheat" ];
@@ -27,6 +27,7 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Create and view interactive cheatsheets on the command-line";
+    mainProgram = "cheat";
     maintainers = with maintainers; [ mic92 ];
     license = with licenses; [ gpl3 mit ];
     inherit (src.meta) homepage;
