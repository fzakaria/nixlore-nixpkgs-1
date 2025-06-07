From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maptool: 1.14.3 -> 1.17.0
Date: Sat, 07 Jun 2025 19:49:11 +0000
Message-ID: <414834.patch.8a0971022d22@nixpkgs.nixlore.dev>
In-Reply-To: <414834@nixpkgs.nixlore.dev>
References: <414834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414834/commits/8a0971022d22887c139eef254ff3b0fdbba9ae05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/maptool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
index 3e57c7055367..2ea65778e1d5 100644
--- a/pkgs/games/maptool/default.nix
+++ b/pkgs/games/maptool/default.nix
@@ -13,11 +13,11 @@
 }:
 let
   pname = "maptool";
-  version = "1.14.3";
+  version = "1.17.0";
   repoBase = "https://github.com/RPTools/maptool";
   src = fetchurl {
     url = "${repoBase}/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";
-    hash = "sha256-KjP6zugQw9r1hvdxqOgTrt4hYMYg+lgjkgkj3tfb38s=";
+    hash = "sha256-EyzHRc3k7mAh5C9AM4L5/ItrxeCUWuWeW1SuJrOh4Xo=";
   };
 
   meta = with lib; {
