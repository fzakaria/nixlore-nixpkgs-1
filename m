From: "aileot" <46470475+aileot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gibo: update license
Date: Sat, 05 Jul 2025 09:31:58 +0000
Message-ID: <422670.patch.03919fdcc714@nixpkgs.nixlore.dev>
In-Reply-To: <422670@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670/commits/03919fdcc714b5fb16a09cc5cd9b74f9125161a2
X-GitHub-Login: aileot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/simonwhitaker/gibo/blob/main/LICENSE
https://github.com/simonwhitaker/gibo/blob/v3.0.14/LICENSE
https://github.com/simonwhitaker/gibo/blob/3c71aa988d9b1734a2cd98fc2d6c2612afb1fe7a/LICENSE
---
 pkgs/by-name/gi/gibo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
index 7c94a2561207..ec59708fcd54 100644
--- a/pkgs/by-name/gi/gibo/package.nix
+++ b/pkgs/by-name/gi/gibo/package.nix
@@ -42,7 +42,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/simonwhitaker/gibo";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.unlicense;
     description = "Shell script for easily accessing gitignore boilerplates";
     platforms = lib.platforms.unix;
     mainProgram = "gibo";
