From: "ok-nick" <nick.libraries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.15.2-Beta -> 0.16.2-Beta
Date: Fri, 29 Nov 2024 17:40:01 +0000
Message-ID: <360172.patch.a2e0940d0f0e@nixpkgs.nixlore.dev>
In-Reply-To: <360172@nixpkgs.nixlore.dev>
References: <360172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360172/commits/a2e0940d0f0ed0b6a752511691fc4aac6d6ebf54
X-GitHub-Login: ok-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index d7ca4c89b144..29c2c7faa680 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.15.2-Beta";
+  version = "0.16.2-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-jOSUtVSiy/S4nsgvfZZqZjxsppqNi90edn8rcTa+pFQ=";
+    sha256 = "sha256-F208+EibyHlCImNig9lHuY05jGoXqNHsCRDKfqAR3g4=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
