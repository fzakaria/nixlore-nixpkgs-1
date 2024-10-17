From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] systemfd: remove adisbladis as maintainer
Date: Thu, 17 Oct 2024 02:38:59 +0000
Message-ID: <349184.patch.030e8e4d4aa2@nixpkgs.nixlore.dev>
In-Reply-To: <349184@nixpkgs.nixlore.dev>
References: <349184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349184/commits/030e8e4d4aa2d2a88011be34ad3af072b9685d22
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/systemfd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/systemfd/default.nix b/pkgs/development/tools/systemfd/default.nix
index 041f88111b00..da562f2bd549 100644
--- a/pkgs/development/tools/systemfd/default.nix
+++ b/pkgs/development/tools/systemfd/default.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage {
     mainProgram = "systemfd";
     homepage = "https://github.com/mitsuhiko/systemfd";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.adisbladis ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 
