From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] nextcloud30Packages.apps.recognize: 8.1.1->8.2.0
Date: Wed, 18 Dec 2024 18:07:45 +0000
Message-ID: <366241.patch.7109bb4913dc@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/7109bb4913dcf76df9cafea35c81fdbe3e9e9e1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed5608b888bc4d312dd5c6374e74a4b656b1ecb3)
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 76038a1bbd8c..0591d8926481 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -12,20 +12,20 @@
 }:
 stdenv.mkDerivation rec {
   pname = "nextcloud-app-recognise";
-  version = "8.1.1";
+  version = "8.2.0";
 
   srcs =
     [
       (fetchurl {
         inherit version;
         url = "https://github.com/nextcloud/recognize/releases/download/v${version}/recognize-${version}.tar.gz";
-        hash = "sha256-RIa2HzX2hfgS7KHGGBsxEdUCqDqXeAs3Xi288qA1gU4=";
+        hash = "sha256-CAORqBdxNQ0x+xIVY2zI07jvsKHaa7eH0jpVuP0eSW4=";
       })
 
       (fetchurl {
         inherit version;
         url = "https://github.com/nextcloud/recognize/archive/refs/tags/v${version}.tar.gz";
-        hash = "sha256-op1Fdm40d8V6V+rfne0ECr60xRjBYrBPrCD3kaNeFfY=";
+        hash = "sha256-s8MQOLU490/Vr/U4GaGlbdrykOAQOKeWE5+tCzn6Dew=";
       })
     ]
     ++ lib.optionals useLibTensorflow [
