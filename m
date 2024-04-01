From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeium: 1.8.16 -> 1.8.21
Date: Mon, 01 Apr 2024 19:52:00 +0000
Message-ID: <300774.patch.0b3d5728c745@nixpkgs.nixlore.dev>
In-Reply-To: <300774@nixpkgs.nixlore.dev>
References: <300774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300774/commits/0b3d5728c7452fd3dc366aba4ff7dadf2be27111
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeium/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/codeium/package.nix b/pkgs/by-name/co/codeium/package.nix
index 923d4fce8f21..08b14d685c19 100644
--- a/pkgs/by-name/co/codeium/package.nix
+++ b/pkgs/by-name/co/codeium/package.nix
@@ -13,10 +13,10 @@ let
   }.${system} or throwSystem;
 
   hash = {
-    x86_64-linux = "sha256-9r3v5xCYYoxfs3zY7/v8K3B5CxJPcNcEtkDU6kuvzGE=";
-    aarch64-linux = "sha256-Q/PktmEfTBX1ycK/7ebsJSE25FQ8dO+ejv+fAOKlNy8=";
-    x86_64-darwin = "sha256-vyv5oyMl9Itu434okNmgRX0A1UTX3ZxJ3Q56akpIbrU=";
-    aarch64-darwin = "sha256-H2ghAfRzDhbCyxrKmJ2ritkUuDeWZzINr8DROzbOyUQ=";
+    x86_64-linux = "sha256-mPiZCUH7enUQeMYhlFBcXWH18lCm48bt6Xo4X2viBxY=";
+    aarch64-linux = "sha256-6JkeA4rjeQvTC3q2w/OZepyzCpCRt6T7AUp1G7GJeLA=";
+    x86_64-darwin = "sha256-UFDSNldECTj9A4GzM3Tn+ZMAe8qnssrQZ+jmmdV06VQ=";
+    aarch64-darwin = "sha256-IxrnEmtlqgKzhY9Mhw2TdJEOnuTMYeL0qQIeRbaJQOs=";
   }.${system} or throwSystem;
 
   bin = "$out/bin/codeium_language_server";
@@ -24,7 +24,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "codeium";
-  version = "1.8.16";
+  version = "1.8.21";
   src = fetchurl {
     name = "${finalAttrs.pname}-${finalAttrs.version}.gz";
     url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${finalAttrs.version}/language_server_${plat}.gz";
