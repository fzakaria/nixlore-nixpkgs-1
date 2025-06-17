From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.sierra-breeze-enhanced: 2.1.0 -> 2.1.1
Date: Tue, 17 Jun 2025 13:48:02 +0000
Message-ID: <417542.patch.01106a1b8dc7@nixpkgs.nixlore.dev>
In-Reply-To: <417542@nixpkgs.nixlore.dev>
References: <417542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417542/commits/01106a1b8dc76ca1ae5b9ce15c215fa05e6d818d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kwin-decorations/sierra-breeze-enhanced/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
index a6857aa856f8..ea98b567fd0b 100644
--- a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
+++ b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
@@ -9,8 +9,8 @@
   useQt5 ? false,
 }:
 let
-  latestVersion = "2.1.0";
-  latestSha256 = "sha256-Dzsl06FdCRGuBv2K5BmowCdaWQpYhe/U7aeQ0Q1T5Z4=";
+  latestVersion = "2.1.1";
+  latestSha256 = "sha256-7mQnJCQr/zm9zEdg2JPr7jQn8uajyCXvyYRQZWxG+Q8=";
 
   qt5Version = "1.3.3";
   qt5Sha256 = "sha256-zTUTsSzy4p0Y7RPOidCtxTjjyvPRyWSQCxA5sUzXcLc=";
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "kupiqu";
     repo = "SierraBreezeEnhanced";
-    rev = if version == "2.1.0" then "V.2.1.0" else "V${version}";
+    rev = if version == "2.1.1" then "V.2.1.1" else "V${version}";
     sha256 = if useQt5 then qt5Sha256 else latestSha256;
   };
 
