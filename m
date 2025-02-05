From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framesh: 0.6.10 -> 0.6.11
Date: Wed, 05 Feb 2025 14:24:34 +0000
Message-ID: <379626.patch.3f4b37621702@nixpkgs.nixlore.dev>
In-Reply-To: <379626@nixpkgs.nixlore.dev>
References: <379626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379626/commits/3f4b3762170293318f3a077bf849d4a88678bb7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framesh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/framesh/package.nix b/pkgs/by-name/fr/framesh/package.nix
index 262f705820d6..a9fe230b7bb8 100644
--- a/pkgs/by-name/fr/framesh/package.nix
+++ b/pkgs/by-name/fr/framesh/package.nix
@@ -7,10 +7,10 @@
 
 let
   pname = "framesh";
-  version = "0.6.10";
+  version = "0.6.11";
   src = fetchurl {
     url = "https://github.com/floating/frame/releases/download/v${version}/Frame-${version}.AppImage";
-    hash = "sha256-h2Y0G7luakd5UVu7bVt9r6xhvyOh80gYMTswmEIcnnk=";
+    hash = "sha256-t60jsA4ojXF805OUrqIOdk8eP9PlwA/g0XxEBCahmb4=";
   };
 
   appimageContents = appimageTools.extractType2 {
