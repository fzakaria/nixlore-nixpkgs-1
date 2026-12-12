From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postcss: 8.5.33 -> 8.5.35
Date: Sat, 12 Dec 2026 16:24:04 +0000
Message-ID: <601416.patch.630f3a9a1e40@nixpkgs.nixlore.dev>
In-Reply-To: <601416@nixpkgs.nixlore.dev>
References: <601416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601416/commits/630f3a9a1e4054eb7b5abb116851c5f2e322fdad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postcss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/postcss/package.nix b/pkgs/by-name/po/postcss/package.nix
index d2bab452cc8b..f7285ecc5b0b 100644
--- a/pkgs/by-name/po/postcss/package.nix
+++ b/pkgs/by-name/po/postcss/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "postcss";
-  version = "8.5.33";
+  version = "8.5.35";
 
   src = fetchFromGitHub {
     owner = "postcss";
     repo = "postcss";
     tag = finalAttrs.version;
-    hash = "sha256-wqXyDGBMSPPuMnkilhAFQ4kkdOZ22mpqD2ErH45HT2E=";
+    hash = "sha256-HGGSe0J6jz3kf64CElEXIOiGXayzUULJ85LOwVFnJAc=";
   };
 
   nativeBuildInputs = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-R9IQwrAt2p2vv5rT8bzmmi5LB5jtcqtsxmqxpYJDLPU=";
+    hash = "sha256-BJxWJkIv18IqHOpVAQrF0cUuRsmGAYH8kxFMqt/S6X8=";
   };
 
   dontBuild = true;
