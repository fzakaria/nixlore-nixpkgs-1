From: "lawcho" <95857153+lawcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipe: fix button images
Date: Thu, 09 Nov 2023 15:25:30 +0000
Message-ID: <266482.patch.20531fbe4f8d@nixpkgs.nixlore.dev>
In-Reply-To: <266482@nixpkgs.nixlore.dev>
References: <266482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266482/commits/20531fbe4f8dc0a8422057c3c058ebac9cf02b8b
X-GitHub-Login: lawcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ipe/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
index 59fe59e910fb..fd5fb779517c 100644
--- a/pkgs/applications/graphics/ipe/default.nix
+++ b/pkgs/applications/graphics/ipe/default.nix
@@ -13,6 +13,7 @@
 , libspiro
 , lua5
 , qtbase
+, qtsvg
 , texliveSmall
 , wrapQtAppsHook
 , zlib
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
     libspiro
     lua5
     qtbase
+    qtsvg
     zlib
   ] ++ (lib.optionals withTeXLive [
     texliveSmall
