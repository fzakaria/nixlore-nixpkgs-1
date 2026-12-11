From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] apkscope: 0.13.0 -> 0.14.0
Date: Fri, 11 Dec 2026 15:52:32 +0000
Message-ID: <600860.patch.9ce7236bfdac@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/9ce7236bfdac7a1bad7b30318276993023190c28
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/suffixing/apkscope/compare/v0.13.0...v0.14.0

Changelog: https://github.com/suffixing/apkscope/releases/tag/v0.14.0
---
 pkgs/by-name/ap/apkscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apkscope/package.nix b/pkgs/by-name/ap/apkscope/package.nix
index dd798a134969..c14e56b00b97 100644
--- a/pkgs/by-name/ap/apkscope/package.nix
+++ b/pkgs/by-name/ap/apkscope/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "apkscope";
-  version = "0.13.0";
+  version = "0.14.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "suffixing";
     repo = "apkscope";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-81Rm0VIrIA7D+AlPddez3drbEcK869H56Twh5ehcmYA=";
+    hash = "sha256-M2dsJ7xjI0TbofKFnrg9oRCYfPIrtZuYvjf41lKywzo=";
   };
 
-  cargoHash = "sha256-ka/Qca7Xps/XqR8uP65TmLJw+kG7X2yXIeftsJgUaAs=";
+  cargoHash = "sha256-yDXa9Yf02kT4bSEby9IIy6DrJ9BqldWrRfrWEFmBsac=";
 
   # The upstream vendor was generated on a non-Linux platform
   buildNoDefaultFeatures = true;
