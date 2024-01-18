From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeium: 1.6.23 -> 1.6.24
Date: Thu, 18 Jan 2024 19:32:53 +0000
Message-ID: <281852.patch.086cd8b9c08a@nixpkgs.nixlore.dev>
In-Reply-To: <281852@nixpkgs.nixlore.dev>
References: <281852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281852/commits/086cd8b9c08a0110e50f1d9ae16e4342e8a4d138
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeium/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/codeium/package.nix b/pkgs/by-name/co/codeium/package.nix
index 60b2318c7d3d..a5a76fcda2ca 100644
--- a/pkgs/by-name/co/codeium/package.nix
+++ b/pkgs/by-name/co/codeium/package.nix
@@ -13,10 +13,10 @@ let
   }.${system} or throwSystem;
 
   hash = {
-    x86_64-linux = "sha256-vr/c7kYXoKlZh7+f1ZPHcmIGw0nB8x1wJt/iR2F9bQI=";
-    aarch64-linux = "sha256-mKLbxj5LSztjHtLWdZFlW4T6S+kN56SZnJNxKZDQIQ4=";
-    x86_64-darwin = "sha256-AllKEadf+1s3XGCXD0PRycvDUyYNL6HLaViBwwaYswU=";
-    aarch64-darwin = "sha256-6Pik3uYLfbeAW4Q4ZxJFt90IH+jhXWKY6kpDA6NAmaA=";
+    x86_64-linux = "sha256-2nykpt9A6nzLosI3uZ8A/+1RTZZol4/xe0CfQL+Rhs0=";
+    aarch64-linux = "sha256-fvJrafiD34XK7FybF827qXHsDG0v/oIh5qM2+1Kn7vQ=";
+    x86_64-darwin = "sha256-vWjZJ5GVt+YubZ83or17lB07a5F6rh4MOItNesebRqk=";
+    aarch64-darwin = "sha256-SZ4CNlvQdvi9/LMM9PMVErMjykIN1W5harCLpAHpzFQ=";
   }.${system} or throwSystem;
 
   bin = "$out/bin/codeium_language_server";
@@ -24,7 +24,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "codeium";
-  version = "1.6.23";
+  version = "1.6.24";
   src = fetchurl {
     name = "${finalAttrs.pname}-${finalAttrs.version}.gz";
     url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${finalAttrs.version}/language_server_${plat}.gz";
