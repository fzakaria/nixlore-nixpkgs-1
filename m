From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] {libburn,libisoburn,libisofs}: remove AndersonTorres from maintainers
Date: Sun, 09 Feb 2025 23:40:29 +0000
Message-ID: <380760.patch.8fc5c39bee7b@nixpkgs.nixlore.dev>
In-Reply-To: <380760@nixpkgs.nixlore.dev>
References: <380760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380760/commits/8fc5c39bee7b45fcc1499a913430f4542f1d69c8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libburn/package.nix    | 1 -
 pkgs/by-name/li/libisoburn/package.nix | 2 +-
 pkgs/by-name/li/libisofs/package.nix   | 1 -
 3 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libburn/package.nix b/pkgs/by-name/li/libburn/package.nix
index 4d4901901ac5..8eafecde7828 100644
--- a/pkgs/by-name/li/libburn/package.nix
+++ b/pkgs/by-name/li/libburn/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       abbradar
-      AndersonTorres
     ];
     mainProgram = "cdrskin";
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/li/libisoburn/package.nix b/pkgs/by-name/li/libisoburn/package.nix
index fec34a434570..c22954354475 100644
--- a/pkgs/by-name/li/libisoburn/package.nix
+++ b/pkgs/by-name/li/libisoburn/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://dev.lovelyhq.com/libburnia/libisoburn/src/tag/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.gpl2Plus;
     mainProgram = "osirrox";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    maintainers = with lib.maintainers; [ ];
     inherit (libisofs.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/li/libisofs/package.nix b/pkgs/by-name/li/libisofs/package.nix
index 1d8b772eabf9..5e6307f2616d 100644
--- a/pkgs/by-name/li/libisofs/package.nix
+++ b/pkgs/by-name/li/libisofs/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       abbradar
-      AndersonTorres
     ];
     platforms = lib.platforms.unix;
   };
