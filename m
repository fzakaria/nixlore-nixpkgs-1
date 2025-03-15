From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] apache-directory-studio: remove redundant parenthesis
Date: Sat, 15 Mar 2025 12:44:11 +0000
Message-ID: <390122.patch.2fbe493988a3@nixpkgs.nixlore.dev>
In-Reply-To: <390122@nixpkgs.nixlore.dev>
References: <390122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390122/commits/2fbe493988a300ca33937afa5167d1900786b271
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5a56529176f713122584632e33f15d615caec15)
---
 pkgs/by-name/ap/apache-directory-studio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apache-directory-studio/package.nix b/pkgs/by-name/ap/apache-directory-studio/package.nix
index 47a3d5fb3fb9..8d607bc77787 100644
--- a/pkgs/by-name/ap/apache-directory-studio/package.nix
+++ b/pkgs/by-name/ap/apache-directory-studio/package.nix
@@ -64,10 +64,10 @@ stdenv.mkDerivation rec {
         "$out/bin/ApacheDirectoryStudio" \
         --prefix PATH : "${jdk}/bin" \
         --prefix LD_LIBRARY_PATH : ${
-          lib.makeLibraryPath ([
+          lib.makeLibraryPath [
             glib
             webkitgtk_4_0
-          ])
+          ]
         } \
         --run "mkdir -p /tmp/SWT-GDBusServer"
     install -D icon.xpm "$out/share/pixmaps/apache-directory-studio.xpm"
