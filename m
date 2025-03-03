From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tika: 2.9.2 -> 2.9.3
Date: Mon, 03 Mar 2025 02:16:19 +0000
Message-ID: <386559.patch.0502f6d0776a@nixpkgs.nixlore.dev>
In-Reply-To: <386559@nixpkgs.nixlore.dev>
References: <386559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386559/commits/0502f6d0776a0bae8fc862e224dc201556917c10
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tika/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ti/tika/package.nix b/pkgs/by-name/ti/tika/package.nix
index 1013c9914cae..e137b2e2e95f 100644
--- a/pkgs/by-name/ti/tika/package.nix
+++ b/pkgs/by-name/ti/tika/package.nix
@@ -13,10 +13,10 @@
 
 let
   mvnDepsHashes = {
-    "x86_64-linux" = "sha256-M8O1EJtlTm+mVy/qxapRcBWxD14eYL/LLUxP2uOBoM4=";
-    "aarch64-linux" = "sha256-+ewdV9g0MfgiBiRAimkIZp9lrOTKnKnBB1LqhIlOSaQ=";
-    "x86_64-darwin" = "sha256-nUAy2+O8REuq6pOWb8d+/c/YxPxj+XwtCtkaxfihDzc=";
-    "aarch64-darwin" = "sha256-D6adBXtBH1IokUwwA2Z6m+6rJP2xg6BK4rcPyDSgo6o=";
+    "x86_64-linux" = "sha256-a2EIxok7Ov2QQntu3fpagzvMAQcBjKwcd1whDNdCm2E=";
+    "aarch64-linux" = "sha256-TUJmlnFJeYY4Pzrmd+9uKb07Tq7HYd4EnAXkbgGCFDk=";
+    "x86_64-darwin" = "sha256-OTctUd4lsH6Z6H7rDYbyAcrBmzpSzFELjPBRN8zUyhY=";
+    "aarch64-darwin" = "sha256-0tNFHEaxAEqrZTTrGCIX53K9MczkqIuDABD/bB6R1KU=";
   };
 
   knownMvnDepsHash =
@@ -25,13 +25,13 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "tika";
-  version = "2.9.2";
+  version = "2.9.3";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "tika";
-    rev = version;
-    hash = "sha256-4pSQcLDKgIcU+YypJ/ywdthi6tI1852fGVOCREzUFH0=";
+    tag = version;
+    hash = "sha256-nuiE+MWJNA4PLprAC0vDBadk34TFsVEDBcCZct1XRxo=";
   };
 
   buildOffline = true;
@@ -79,7 +79,7 @@ maven.buildMavenPackage rec {
 
   meta = {
     changelog = "https://github.com/apache/tika/blob/${src.rev}/CHANGES.txt";
-    description = "A toolkit for extracting metadata and text from over a thousand different file types";
+    description = "Toolkit for extracting metadata and text from over a thousand different file types";
     longDescription = ''
       The Apache Tika™ toolkit detects and extracts metadata and text
       from over a thousand different file types (such as PPT, XLS, and PDF).
