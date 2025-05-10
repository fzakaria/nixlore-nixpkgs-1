From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tuistash: remove redundant platform
Date: Sat, 10 May 2025 16:40:12 +0000
Message-ID: <405939.patch.947f4ac4f9cf@nixpkgs.nixlore.dev>
In-Reply-To: <405939@nixpkgs.nixlore.dev>
References: <405939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405939/commits/947f4ac4f9cf436f8d0d24fbc3d3fa1cf679a60b
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuistash/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuistash/package.nix b/pkgs/by-name/tu/tuistash/package.nix
index 1863f041b585..09115ee5d523 100644
--- a/pkgs/by-name/tu/tuistash/package.nix
+++ b/pkgs/by-name/tu/tuistash/package.nix
@@ -31,6 +31,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = [ lib.licenses.asl20 ];
     maintainers = [ lib.maintainers.kpbaks ];
     mainProgram = "tuistash";
-    platforms = lib.platforms.all;
   };
 })
