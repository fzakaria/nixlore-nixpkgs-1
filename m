From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framesh: 0.6.9 -> 0.6.10
Date: Sat, 25 Jan 2025 01:15:32 +0000
Message-ID: <376557.patch.58810f9239df@nixpkgs.nixlore.dev>
In-Reply-To: <376557@nixpkgs.nixlore.dev>
References: <376557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376557/commits/58810f9239df91db2bc66d2cdeedb9b0fbcee9fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framesh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/framesh/package.nix b/pkgs/by-name/fr/framesh/package.nix
index 5cc572eeac82..262f705820d6 100644
--- a/pkgs/by-name/fr/framesh/package.nix
+++ b/pkgs/by-name/fr/framesh/package.nix
@@ -7,10 +7,10 @@
 
 let
   pname = "framesh";
-  version = "0.6.9";
+  version = "0.6.10";
   src = fetchurl {
     url = "https://github.com/floating/frame/releases/download/v${version}/Frame-${version}.AppImage";
-    hash = "sha256-SsQIAg5DttvNJk1z+GJq4+e0Qa/j+VEKPV2bPA6+V8A=";
+    hash = "sha256-h2Y0G7luakd5UVu7bVt9r6xhvyOh80gYMTswmEIcnnk=";
   };
 
   appimageContents = appimageTools.extractType2 {
