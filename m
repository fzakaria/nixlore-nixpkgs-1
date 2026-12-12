From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apify-cli: 1.14.0 -> 1.15.0
Date: Sat, 12 Dec 2026 11:23:10 +0000
Message-ID: <601261.patch.527e68f4c1ba@nixpkgs.nixlore.dev>
In-Reply-To: <601261@nixpkgs.nixlore.dev>
References: <601261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601261/commits/527e68f4c1ba72029b613a98494202562e557ab8
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apify/apify-cli/compare/v1.14.0...v1.15.0

Changelog: https://github.com/apify/apify-cli/releases/tag/v1.15.0
---
 pkgs/by-name/ap/apify-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apify-cli/package.nix b/pkgs/by-name/ap/apify-cli/package.nix
index 9b992b5c65ee..39dcb28b790a 100644
--- a/pkgs/by-name/ap/apify-cli/package.nix
+++ b/pkgs/by-name/ap/apify-cli/package.nix
@@ -13,7 +13,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "apify-cli";
-  version = "1.14.0";
+  version = "1.15.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "apify";
     repo = "apify-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XnOIcfN/vytf8i2m+OkbrIbqauC7gGpsRxEZk6F5Bn0=";
+    hash = "sha256-BBSXeDzXWjNcvZvPRprhaAciAiWljV+YnsaMnWy1u6k=";
   };
 
   # The workspace also has the docs website, which the CLI does not need.
@@ -36,7 +36,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-w/yRCeRdqkNkmGAEe8O8naNCq95oSgJWtkceKZ8bHzU=";
+    hash = "sha256-YFNcRaB8ftCPR5xMICRbr3ekZkeeKI4MJUegSAycKZ4=";
   };
 
   nativeBuildInputs = [
