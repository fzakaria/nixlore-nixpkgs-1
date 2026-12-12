From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauthy: 0.38.2 -> 0.38.3
Date: Sat, 12 Dec 2026 04:00:51 +0000
Message-ID: <601156.patch.5248d0de774d@nixpkgs.nixlore.dev>
In-Reply-To: <601156@nixpkgs.nixlore.dev>
References: <601156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601156/commits/5248d0de774dbd8492746c6dcec451c27c275e1f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sebadob/rauthy/releases/tag/v0.38.3
---
 pkgs/by-name/ra/rauthy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 5e2ec0339b80..2a93fabce4a0 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -19,13 +19,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rauthy";
-  version = "0.38.2";
+  version = "0.38.3";
 
   src = fetchFromGitHub {
     owner = "sebadob";
     repo = "rauthy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tLIMasWYufv8k4xCct0I2Gsa+hQZZKrGHfcKqxSITDQ=";
+    hash = "sha256-xjFe4P1YY2s87a65d44AQCTcLSBSjVeOxtgon8TCFuk=";
   };
 
   nativeBuildInputs = [
@@ -49,10 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/frontend";
-    hash = "sha256-WbZRLzf/Z53dY9BlY4GMLF+O5KNPQsf34XVlxZOEQ1Q=";
+    hash = "sha256-IjYGvzo1XEQMxmxXPi8mzrDZw/oedNMgn+S19yiMPww=";
   };
 
-  cargoHash = "sha256-kGvofa7AW7dM2yEr5j62U71wVINkMjsyhpIwhjFbVZ8=";
+  cargoHash = "sha256-IlBdiLy8D4Y61Q4SHP6NwnaP21EP2msQ3m1unHUz3qI=";
 
   # Fetch the FIDO MDS blob from archive.org as it's otherwise unversioned and heavily ratelimited.
   fidoMdsBlob = fetchurl {
