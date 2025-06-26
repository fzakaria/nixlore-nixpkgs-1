From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maptool: 1.17.0 -> 1.17.1
Date: Thu, 26 Jun 2025 15:02:55 +0000
Message-ID: <420265.patch.cb9cfc5e70e6@nixpkgs.nixlore.dev>
In-Reply-To: <420265@nixpkgs.nixlore.dev>
References: <420265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420265/commits/cb9cfc5e70e6a405e747a5d8f550fa609fa03251
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/maptool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
index 2ea65778e1d5..0365cb52d429 100644
--- a/pkgs/games/maptool/default.nix
+++ b/pkgs/games/maptool/default.nix
@@ -13,11 +13,11 @@
 }:
 let
   pname = "maptool";
-  version = "1.17.0";
+  version = "1.17.1";
   repoBase = "https://github.com/RPTools/maptool";
   src = fetchurl {
     url = "${repoBase}/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";
-    hash = "sha256-EyzHRc3k7mAh5C9AM4L5/ItrxeCUWuWeW1SuJrOh4Xo=";
+    hash = "sha256-yPuZUPRP0O+5Grj53xteZovowuFxOo4q6qL3mnjgIu0=";
   };
 
   meta = with lib; {
