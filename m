From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] newsraft: add luftmensch-luftmensch maintainer
Date: Sat, 04 Jan 2025 16:21:20 +0000
Message-ID: <370893.patch.ec96d56b2926@nixpkgs.nixlore.dev>
In-Reply-To: <370893@nixpkgs.nixlore.dev>
References: <370893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370893/commits/ec96d56b2926bed3a6c9d0197c48e9c878b8500a
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newsraft/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/newsraft/package.nix b/pkgs/by-name/ne/newsraft/package.nix
index 7116c7d63031..5304c5e83ee9 100644
--- a/pkgs/by-name/ne/newsraft/package.nix
+++ b/pkgs/by-name/ne/newsraft/package.nix
@@ -42,7 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Feed reader for terminal";
     homepage = "https://codeberg.org/grisha/newsraft";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = with lib.maintainers; [
+      arthsmn
+      luftmensch-luftmensch
+    ];
     mainProgram = "newsraft";
     platforms = lib.platforms.all;
   };
