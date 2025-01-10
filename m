From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] mvfst: 2024.12.09.00 -> 2025.01.06.00
Date: Fri, 10 Jan 2025 23:23:47 +0000
Message-ID: <372782.patch.61573fe6af0c@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/61573fe6af0c37997c1b9f08ce020b728c7b92b7
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/mvfst/compare/refs/tags/v2024.12.09.00...v2025.01.06.00
---
 pkgs/by-name/mv/mvfst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index 7e961b52e65c..7823ea3ab2e6 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvfst";
-  version = "2024.12.09.00";
+  version = "2025.01.06.00";
 
   outputs = [
     "bin"
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "mvfst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AZauUGOJxspBLSg3bAV3xviYkH4wm7aPJ8SrD+mPHBM=";
+    hash = "sha256-xgqVksPcm9CStAK32oNz7DT0CVzFb8ANohNxtyP0iT0=";
   };
 
   nativeBuildInputs = [
