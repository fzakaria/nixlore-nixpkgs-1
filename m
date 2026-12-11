From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] treewide: update mvnHashes after maven update
Date: Fri, 11 Dec 2026 17:50:17 +0000
Message-ID: <600934.patch.72206d558e62@nixpkgs.nixlore.dev>
In-Reply-To: <600934@nixpkgs.nixlore.dev>
References: <600934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600934/commits/72206d558e62f00e5438d4785462d472564d2010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d50fdbc41a5b3fd961b1cfc931810ff646319b57)
---
 pkgs/by-name/de/dependency-track/package.nix | 2 +-
 pkgs/by-name/jn/jnr-posix/package.nix        | 2 +-
 pkgs/by-name/jp/jpmml-evaluator/package.nix  | 2 +-
 pkgs/by-name/ns/ns-usbloader/package.nix     | 2 +-
 pkgs/by-name/sc/schemaspy/package.nix        | 2 +-
 pkgs/by-name/so/sonarlint-ls/package.nix     | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
index fabd175c3b69..ae9a1e6fe1a7 100644
--- a/pkgs/by-name/de/dependency-track/package.nix
+++ b/pkgs/by-name/de/dependency-track/package.nix
@@ -80,7 +80,7 @@ maven.buildMavenPackage rec {
   '';
 
   mvnJdk = jre_headless;
-  mvnHash = "sha256-hCiDcmZENAiaZ3cao9bzXsJk2U8TmVYlHeIgNutFUGM=";
+  mvnHash = "sha256-+/He+ZWDIlvQ+Bp8H8VTWbliCRcZqMmNsE3mGYY36T0=";
   manualMvnArtifacts = [
     "com.coderplus.maven.plugins:copy-rename-maven-plugin:1.0.1"
     # added to saticfy protobuf compiler plugin dependency resolving
diff --git a/pkgs/by-name/jn/jnr-posix/package.nix b/pkgs/by-name/jn/jnr-posix/package.nix
index 8948a2b83a0d..7c54e5bc6581 100644
--- a/pkgs/by-name/jn/jnr-posix/package.nix
+++ b/pkgs/by-name/jn/jnr-posix/package.nix
@@ -45,7 +45,7 @@ let
     '';
 
     outputHashMode = "recursive";
-    outputHash = "sha256-TBYPXy7jWnCn/d1/u/uAclFGeazdhjMkFwNXJm7zbK0=";
+    outputHash = "sha256-T5AFOjpbpnDrfDkHMAD6GqLiZIaIp0uvBJXiHMU+elw=";
 
     doCheck = false;
   };
diff --git a/pkgs/by-name/jp/jpmml-evaluator/package.nix b/pkgs/by-name/jp/jpmml-evaluator/package.nix
index 8c16c4ebef38..d80c3d16d5a4 100644
--- a/pkgs/by-name/jp/jpmml-evaluator/package.nix
+++ b/pkgs/by-name/jp/jpmml-evaluator/package.nix
@@ -37,7 +37,7 @@ maven.buildMavenPackage (finalAttrs: {
         '<guava.version>33.5.0-jre</guava.version>'
   '';
 
-  mvnHash = "sha256-+sgeNjZs1bWCqdi2JQ2LxoW6BC3+0EQMr/cjWh1NbZA=";
+  mvnHash = "sha256-60qxDP2otbUxi0SQH9UxQRxAAK/RbUVgLmbrO/XqSz4=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
diff --git a/pkgs/by-name/ns/ns-usbloader/package.nix b/pkgs/by-name/ns/ns-usbloader/package.nix
index f2af7ecf432e..0390802bb7c7 100644
--- a/pkgs/by-name/ns/ns-usbloader/package.nix
+++ b/pkgs/by-name/ns/ns-usbloader/package.nix
@@ -46,7 +46,7 @@ maven.buildMavenPackage rec {
   mvnHash = selectSystem {
     x86_64-linux = "sha256-vXZAlZOh9pXNF1RL78oQRal5pkXFRKDz/7SP9LibgiA=";
     aarch64-linux = "sha256-xC+feb41EPi30gBrVR8usanVULI2Pt0knztzNagPQiw=";
-    aarch64-darwin = "sha256-n6JWWqEw/dvHogfAQCQsoaCyGaTpxEqIXwcrc6qyCgY=";
+    aarch64-darwin = "sha256-gIbbKhSH+4dG8EK86uCWOQxGgw2Q3qTDb3/I+6/Lra8=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/sc/schemaspy/package.nix b/pkgs/by-name/sc/schemaspy/package.nix
index 8549a057d7b5..092bbcd25827 100644
--- a/pkgs/by-name/sc/schemaspy/package.nix
+++ b/pkgs/by-name/sc/schemaspy/package.nix
@@ -20,7 +20,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnParameters = "-Dmaven.test.skip=true -Dmaven.buildNumber.skip=true";
-  mvnHash = "sha256-XMbStix0XAFwsnLM2g+nxNc/USUN0O7mqkHTQRjZG5c=";
+  mvnHash = "sha256-BDQj2Bhtksw98nHX59Ajfwba4c0KW6R0nLbRVUggrXQ=";
 
   nativeBuildInputs = [
     makeWrapper
diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
index 71ab820c52dc..0f31578d6a5d 100644
--- a/pkgs/by-name/so/sonarlint-ls/package.nix
+++ b/pkgs/by-name/so/sonarlint-ls/package.nix
@@ -25,7 +25,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk17;
-  mvnHash = "sha256-nL6hIrEsmIXzJxjbBHQdZTgaNFCnG98wbLS6I1DZXU4=";
+  mvnHash = "sha256-PUCdkIfnRPD4xF9bZ4irP3o5UHxSB7bDupuvf+bIciE=";
 
   # Disables failing tests which either need network access or are flaky.
   mvnParameters = lib.escapeShellArgs [
