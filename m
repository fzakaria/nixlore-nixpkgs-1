From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forge-mtg: 1.6.57 -> 1.6.58
Date: Sun, 03 Dec 2023 00:34:20 +0000
Message-ID: <271791.patch.7c76f0b797a5@nixpkgs.nixlore.dev>
In-Reply-To: <271791@nixpkgs.nixlore.dev>
References: <271791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271791/commits/7c76f0b797a56711bcfcc6a0f7d26007266511d1
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/forge-mtg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/forge-mtg/default.nix b/pkgs/games/forge-mtg/default.nix
index cc5c56977bb9..1613f9e9d5e9 100644
--- a/pkgs/games/forge-mtg/default.nix
+++ b/pkgs/games/forge-mtg/default.nix
@@ -8,13 +8,13 @@
 }:
 
 let
-  version = "1.6.57";
+  version = "1.6.58";
 
   src = fetchFromGitHub {
     owner = "Card-Forge";
     repo = "forge";
     rev = "forge-${version}";
-    hash = "sha256-pxnnqLfyblbIgIRZZrx8Y8K43zUv9mu7PzZ7zltpEUQ=";
+    hash = "sha256-6SjCCXvSxkEE+LgLJ97rkXLUtSYBCagNObfbxAwOiBU=";
   };
 
   # launch4j downloads and runs a native binary during the package phase.
@@ -27,7 +27,7 @@ maven.buildMavenPackage {
 
   # Tests need a running Xorg.
   mvnParameters = "-DskipTests";
-  mvnHash = "sha256-QK9g0tG75lIhEtf4jW03N32YbD9Fe5iI0JTuqmCTtnE=";
+  mvnHash = "sha256-XBjOG0jSiKGMKwbUYmYhM0AuForccZhqpNG6w+5T4S8=";
 
   nativeBuildInputs = [ makeWrapper ];
 
