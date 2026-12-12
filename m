From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikz-editor: 1.3.0 -> 1.4.0
Date: Sat, 12 Dec 2026 01:34:52 +0000
Message-ID: <601121.patch.f343625f5670@nixpkgs.nixlore.dev>
In-Reply-To: <601121@nixpkgs.nixlore.dev>
References: <601121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601121/commits/f343625f567096bb2637f3da074bb245a5b1159d
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DominikPeters/tikz-editor/compare/app-v1.3.0...app-v1.4.0
---
 pkgs/by-name/ti/tikz-editor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tikz-editor/package.nix b/pkgs/by-name/ti/tikz-editor/package.nix
index 8b84a71f4746..3b1e3a73f4de 100644
--- a/pkgs/by-name/ti/tikz-editor/package.nix
+++ b/pkgs/by-name/ti/tikz-editor/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tikz-editor";
-  version = "1.3.0";
+  version = "1.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -25,16 +25,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DominikPeters";
     repo = "tikz-editor";
     tag = "app-v${finalAttrs.version}";
-    hash = "sha256-Y9EGNvjh+3eGm7ynxC05QH1jfS3pipAjmP2Mnd/xMFs=";
+    hash = "sha256-uvTSzSTgWqlMHsVGA+tFMqVGeqgk8+YT34yGIGq2iRk=";
   };
 
   cargoRoot = "apps/desktop/src-tauri";
-  cargoHash = "sha256-lvxkEEMGJeo3wiIa94qp+A9JBuYDPwkKhsDn9p/yRy4=";
+  cargoHash = "sha256-YkYJPo9FpKhGxBsRiuCnqFqllI3f03Dc17IKCNWPPls=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-ZlsxWDXYCvuvDi2Nr41eM4Z4UQ97V5QI8VHhPNIqCPI=";
+    hash = "sha256-Y/qwlBcPMzFesLHZIg455pGVqJBxoImxRYXfJzkaukc=";
   };
 
   preBuild = ''
