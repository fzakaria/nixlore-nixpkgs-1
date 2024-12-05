From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j-desktop: 1.5.9 -> 1.6.0
Date: Thu, 05 Dec 2024 09:17:48 +0000
Message-ID: <362015.patch.8f55d7c961ad@nixpkgs.nixlore.dev>
In-Reply-To: <362015@nixpkgs.nixlore.dev>
References: <362015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362015/commits/8f55d7c961adfe8557363573c1365e477021c0b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo4j-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neo4j-desktop/package.nix b/pkgs/by-name/ne/neo4j-desktop/package.nix
index e97acc0d2561..c109a292ed4f 100644
--- a/pkgs/by-name/ne/neo4j-desktop/package.nix
+++ b/pkgs/by-name/ne/neo4j-desktop/package.nix
@@ -1,11 +1,11 @@
 { appimageTools, lib, fetchurl }:
 let
   pname = "neo4j-desktop";
-  version = "1.5.9";
+  version = "1.6.0";
 
   src = fetchurl {
     url = "https://s3-eu-west-1.amazonaws.com/dist.neo4j.org/${pname}/linux-offline/${pname}-${version}-x86_64.AppImage";
-    hash = "sha256-04I1p5wtndIflHqS5qQVf3s8F9ORJ+oy4wi/5PQbnWk=";
+    hash = "sha256-/ptMEU4BM5mPK4KWWRdor6N8gw3oaNgyzD0c4jI+3fI=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
