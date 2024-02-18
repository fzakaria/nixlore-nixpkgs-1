From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badlion-client: 3.15.0 -> 4.1.1
Date: Sun, 18 Feb 2024 19:09:53 +0000
Message-ID: <289812.patch.871b3fc619ea@nixpkgs.nixlore.dev>
In-Reply-To: <289812@nixpkgs.nixlore.dev>
References: <289812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289812/commits/871b3fc619eafce7848dd3947e0b2cf3894086e7
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/badlion-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
index 6772557a3ea5..1978f72d90cf 100644
--- a/pkgs/games/badlion-client/default.nix
+++ b/pkgs/games/badlion-client/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "badlion-client";
-  version = "3.15.0";
+  version = "4.1.1";
 
   src = fetchurl {
     url = "https://client-updates-cdn77.badlion.net/BadlionClient";
-    hash = "sha256-HqMgY9+Xnp4uSTWr//REZGv3p7ivwLX97vxGD5wqu9E=";
+    hash = "sha256-hQQ+0RqVW6G7Hrrd0GdIHPcgx5XPEyMM//heNAj4fn4=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
