From: "ok-nick" <nick.libraries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aerospace: 0.18.5-Beta -> 0.19.0-Beta
Date: Fri, 11 Jul 2025 03:12:39 +0000
Message-ID: <424214.patch.8cb95259b666@nixpkgs.nixlore.dev>
In-Reply-To: <424214@nixpkgs.nixlore.dev>
References: <424214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424214/commits/8cb95259b66620ff5ce7fa41501a624fd013d97c
X-GitHub-Login: ok-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 1731a4a66d9a..1cf1b148e4b5 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.18.5-Beta";
+  version = "0.19.0-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-rF4emnLNVE1fFlxExliN7clSBocBrPwQOwBqRtX9Q4o=";
+    sha256 = "sha256-Sq9Y/g3pR/G4546PXX9ROOi+m6zSNkl9VEU0pY9ykEc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/nikitabobko/AeroSpace";
     description = "i3-like tiling window manager for macOS";
     platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ alexandru0-dev ];
+    maintainers = with lib.maintainers; [ alexandru0-dev ok-nick ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
