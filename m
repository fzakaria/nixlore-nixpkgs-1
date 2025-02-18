From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] excalidraw_export: reenable darwin builds
Date: Tue, 18 Feb 2025 13:12:13 +0000
Message-ID: <383101.patch.51ace5ab1ae7@nixpkgs.nixlore.dev>
In-Reply-To: <383101@nixpkgs.nixlore.dev>
References: <383101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383101/commits/51ace5ab1ae7ff4f4944a50c59715b2f8dc10b04
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/excalidraw_export/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ex/excalidraw_export/package.nix b/pkgs/by-name/ex/excalidraw_export/package.nix
index afc691e4ba36..1f118e677a6b 100644
--- a/pkgs/by-name/ex/excalidraw_export/package.nix
+++ b/pkgs/by-name/ex/excalidraw_export/package.nix
@@ -5,7 +5,6 @@
   cairo,
   pango,
   pkg-config,
-  stdenv,
 }:
 
 buildNpmPackage {
@@ -41,6 +40,5 @@ buildNpmPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ venikx ];
     mainProgram = "excalidraw_export";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
