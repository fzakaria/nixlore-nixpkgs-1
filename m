From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yed: use archive.org link to reproduce even when pruned
Date: Wed, 12 Feb 2025 13:05:47 +0000
Message-ID: <381446.patch.96df4116de67@nixpkgs.nixlore.dev>
In-Reply-To: <381446@nixpkgs.nixlore.dev>
References: <381446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381446/commits/96df4116de67588f3337a6fabb4f024d56bf23e4
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ye/yed/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ye/yed/package.nix b/pkgs/by-name/ye/yed/package.nix
index 0b3a56ef9e38..0665320956b2 100644
--- a/pkgs/by-name/ye/yed/package.nix
+++ b/pkgs/by-name/ye/yed/package.nix
@@ -13,7 +13,8 @@ stdenv.mkDerivation rec {
   version = "3.25";
 
   src = fetchzip {
-    url = "https://www.yworks.com/resources/yed/demo/${pname}-${version}.zip";
+    # to update: archive https://www.yworks.com/resources/yed/demo/yEd-${version}.zip
+    url = "https://web.archive.org/web/20250212125159/https://www.yworks.com/resources/yed/demo/yEd-${version}.zip";
     sha256 = "sha256-6Z24XmFPK+aomO7hImN4AdN08kjOsyn9PvHToyQj8sk=";
   };
 
