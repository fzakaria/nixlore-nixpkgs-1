From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [23.11] brave: 1.63.161 -> 1.63.165
Date: Tue, 05 Mar 2024 02:04:21 +0000
Message-ID: <293389.patch.b735ae3d51ff@nixpkgs.nixlore.dev>
In-Reply-To: <293389@nixpkgs.nixlore.dev>
References: <293389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293389/commits/b735ae3d51ff0ffe4c63f5efbc12efca70e929d2
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brave: 1.63.161 -> 1.63.162

(cherry picked from commit c342dd586c09290cc83c9261f79f7eebf12ced50)

brave: 1.63.162 -> 1.63.165

(cherry picked from commit 002c579a4ae0890309b64294e969e659ba18513b)
---
 pkgs/applications/networking/browsers/brave/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 0a1b8c045565..776f75674212 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -92,11 +92,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "brave";
-  version = "1.63.161";
+  version = "1.63.165";
 
   src = fetchurl {
     url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-    hash = "sha256-FAoQ/b88HtrtTq+yEiUzlsZAnUbps9bb0V9Iy3IIMR0=";
+    hash = "sha256-UyzOV6sUv7WdwN31TIg35HGchrUSXnvzk3Aba/d8dJc=";
   };
 
   dontConfigure = true;
