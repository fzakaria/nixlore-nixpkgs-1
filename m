From: "Florian" <mrflos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/ye/yeswiki/package.nix
Date: Mon, 26 Aug 2024 08:32:56 +0000
Message-ID: <337419.patch.1963a58721fc@nixpkgs.nixlore.dev>
In-Reply-To: <337419@nixpkgs.nixlore.dev>
References: <337419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337419/commits/1963a58721fcdf595e6050eb583865b158a86e63
X-GitHub-Login: mrflos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/ye/yeswiki/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index cfeb0805687a..d260a3f81bdb 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -39,14 +39,14 @@ stdenv.mkDerivation {
       runHook postInstall
     '';
 
-  meta = with lib; {
+  meta = {
     description = "Publish, edit and share your content with a user-friendly tool for building collaborative platforms";
-    license = licenses.agpl3Plus;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://www.yeswiki.net";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       ppom
       mrflos
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 }
