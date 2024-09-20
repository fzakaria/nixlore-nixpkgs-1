From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hoppscotch: fix meta.changelog
Date: Fri, 20 Sep 2024 17:52:22 +0000
Message-ID: <343315.patch.00cc352311ac@nixpkgs.nixlore.dev>
In-Reply-To: <343315@nixpkgs.nixlore.dev>
References: <343315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343315/commits/00cc352311acebecf0cbb487edc3e27388853281
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hoppscotch/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/hoppscotch/package.nix b/pkgs/by-name/ho/hoppscotch/package.nix
index c37211ee91a0..5fd0dfe9e150 100644
--- a/pkgs/by-name/ho/hoppscotch/package.nix
+++ b/pkgs/by-name/ho/hoppscotch/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   appimageTools,
   undmg,
-  copyDesktopItems,
 }:
 
 let
@@ -39,7 +38,7 @@ let
     '';
     homepage = "https://hoppscotch.com";
     downloadPage = "https://hoppscotch.com/downloads";
-    changelog = "https://github.com/hoppscotch/hoppscotch/releases/tag/2024.8.1";
+    changelog = "https://github.com/hoppscotch/hoppscotch/releases/tag/20${lib.head (lib.splitString "-" version)}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ DataHearth ];
     mainProgram = "hoppscotch";
