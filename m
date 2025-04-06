From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird-lg: 1.3.5 -> 1.3.8
Date: Sun, 06 Apr 2025 07:58:00 +0000
Message-ID: <396505.patch.5a3ace7b6416@nixpkgs.nixlore.dev>
In-Reply-To: <396505@nixpkgs.nixlore.dev>
References: <396505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396505/commits/5a3ace7b641685fd7173c28315e9a828b7eb75a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes (as per the release notes):

- v1.3.6: Show dynamic BGP sessions without any color
- v1.3.7: No functionality change
- v1.3.8: Fix displaying Chinese characters and special characters
  (`<`, `>`, `&`) in BGPmap graph

(cherry picked from commit 7052141f53918dbc2f532ffb8f82348c4d478482)
---
 pkgs/by-name/bi/bird-lg/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bird-lg/package.nix b/pkgs/by-name/bi/bird-lg/package.nix
index db6fb798c0d4..8bb1180a8fa2 100644
--- a/pkgs/by-name/bi/bird-lg/package.nix
+++ b/pkgs/by-name/bi/bird-lg/package.nix
@@ -9,13 +9,13 @@ let
     { modRoot, vendorHash }:
     buildGoModule rec {
       pname = "bird-lg-${modRoot}";
-      version = "1.3.5";
+      version = "1.3.8";
 
       src = fetchFromGitHub {
         owner = "xddxdd";
         repo = "bird-lg-go";
         rev = "v${version}";
-        hash = "sha256-lWpTIuN+wCSDBHmpRIfVG8Z1Qx1s55MnJomQPjczB5k=";
+        hash = "sha256-j81cfHqXNsTM93ofxXz+smkjN8OdJXxtm9z5LdzC+r8=";
       };
 
       doDist = false;
@@ -41,12 +41,12 @@ let
 
   bird-lg-frontend = generic {
     modRoot = "frontend";
-    vendorHash = "sha256-+M9Mlqck2E/ETW+NXsKwIeWlmZAaBU07fgDhKUU9PAI=";
+    vendorHash = "sha256-luJuIZ0xN8mdtWwTlfEDnAwMgt+Tzxlk2ZIDPIwHpcY=";
   };
 
   bird-lg-proxy = generic {
     modRoot = "proxy";
-    vendorHash = "sha256-nBTLQUX68f98D0RTlyX0gnvhQ+bu8d3Vv67J/YoXJxs=";
+    vendorHash = "sha256-OVyfPmLTHV5RFdLgRHEH/GqxuG5MnGt9Koz0DxpSg+4=";
   };
 in
 symlinkJoin {
