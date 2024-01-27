From: "Edmund Miller" <git@edmundmiller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pixi: add edmundmiller to maintainers
Date: Sat, 27 Jan 2024 19:57:43 +0000
Message-ID: <284324.patch.8f064d0320bd@nixpkgs.nixlore.dev>
In-Reply-To: <284324@nixpkgs.nixlore.dev>
References: <284324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284324/commits/8f064d0320bd9c024d2680119485d28f1b48223b
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index c7480786b17c..aa081c7e69a8 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage rec {
     description = "Package management made easy";
     homepage = "https://pixi.sh/";
     license = licenses.bsd3;
-    maintainers = with lib.maintainers; [ aaronjheng ];
+    maintainers = with lib.maintainers; [ aaronjheng edmundmiller ];
     mainProgram = "pixi";
   };
 }
