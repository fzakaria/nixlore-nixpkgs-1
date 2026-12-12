From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxfmt: 0.80.0 -> 0.82.0
Date: Sat, 12 Dec 2026 17:51:50 +0000
Message-ID: <601441.patch.a017f4697b55@nixpkgs.nixlore.dev>
In-Reply-To: <601441@nixpkgs.nixlore.dev>
References: <601441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601441/commits/a017f4697b55a60c5058253dc7098b227aa54ccf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxfmt/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
index 32ada6f3ecfc..72e0606b042b 100644
--- a/pkgs/by-name/ox/oxfmt/package.nix
+++ b/pkgs/by-name/ox/oxfmt/package.nix
@@ -24,7 +24,7 @@ in
 # Build the upstream npm CLI to retain Prettier support alongside the Rust formatter.
 stdenv.mkDerivation (finalAttrs: {
   pname = "oxfmt";
-  version = "0.80.0";
+  version = "0.82.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -33,12 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxfmt_v${finalAttrs.version}";
-    hash = "sha256-eT/CO5Y276lrSIB7NzSOGlTIquOXbg3SD8Y4zHkUa8k=";
+    hash = "sha256-LzAIBmEPovwPF8JnzxyYUab2nP3YJJAsePURPc3zCNM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ebYn7XXWIKOTTbhEYaAMidg3NamljMvm+0z7RGq/fdA=";
+    hash = "sha256-tpX4xVQxfBiTPky04fJmazxOXYPoMYpFL88nfRVcW14=";
   };
 
   pnpmWorkspaces = [ "oxfmt-app" ];
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-bEgchFS3dLXL0x7pn4DXSeDItHmxkVEBTAPyiqyLnww=";
+    hash = "sha256-aipTMXaWN9viA9g4st1hRkKjcXkAXVLbQMaTONHRq8o=";
   };
 
   nativeBuildInputs = [
