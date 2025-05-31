From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] readability-cli: add JuliusFreudenberger as maintainer
Date: Sat, 31 May 2025 20:56:20 +0000
Message-ID: <412761.patch.273ef38f3b19@nixpkgs.nixlore.dev>
In-Reply-To: <412761@nixpkgs.nixlore.dev>
References: <412761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412761/commits/273ef38f3b191f7e3a15201e4d2de164f8c2f48e
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readability-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/readability-cli/package.nix b/pkgs/by-name/re/readability-cli/package.nix
index a7bc5a158b1f..ad6085c13a48 100644
--- a/pkgs/by-name/re/readability-cli/package.nix
+++ b/pkgs/by-name/re/readability-cli/package.nix
@@ -39,7 +39,7 @@ buildNpmPackage (finalAttrs: {
     description = "Firefox Reader Mode in your terminal - get useful text from a web page using Mozilla's Readability library";
     homepage = "https://gitlab.com/gardenappl/readability-cli";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ juliusfreudenberger ];
     mainProgram = "readable";
   };
 })
