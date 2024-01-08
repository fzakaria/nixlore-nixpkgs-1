From: "NixOS" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] 2.6.0
Date: Mon, 08 Jan 2024 17:58:41 +0000
Message-ID: <279648.patch.9b2c659e8717@nixpkgs.nixlore.dev>
In-Reply-To: <279648@nixpkgs.nixlore.dev>
References: <279648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279648/commits/9b2c659e8717ec52279fbd91583070d17077b124
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/tart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
index 1389cd676e2c..4b488e826914 100644
--- a/pkgs/applications/virtualization/tart/default.nix
+++ b/pkgs/applications/virtualization/tart/default.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = let
     binaryTarget = "arm64";
     throwError = throw "Unknown target ${binaryTarget} for tart package!";
     hash = {
-        "arm64" = "sha256-wQBvMRsywYiqi65RrtqCKEsOVCdnL3KfR8VTj+7/uA8=";
+        "arm64" = "sha256-QtVqgmjYpLAhFibW1DIVWNYiOjHB1X/YY6zRVB+1soA=";
     }.${binaryTarget} or throwError;
   in fetchurl {
       url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-${binaryTarget}.tar.gz";
