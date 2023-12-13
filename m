From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeium: 1.4.26 -> 1.6.9
Date: Wed, 13 Dec 2023 22:10:10 +0000
Message-ID: <274074.patch.17567b01e179@nixpkgs.nixlore.dev>
In-Reply-To: <274074@nixpkgs.nixlore.dev>
References: <274074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274074/commits/17567b01e179fa6d18aa059291a073c2c4407252
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeium/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/codeium/package.nix b/pkgs/by-name/co/codeium/package.nix
index 5891372364d9..5c4cf0345def 100644
--- a/pkgs/by-name/co/codeium/package.nix
+++ b/pkgs/by-name/co/codeium/package.nix
@@ -13,10 +13,10 @@ let
   }.${system} or throwSystem;
 
   hash = {
-    x86_64-linux = "sha256-/6ss/VRH4ehEgC0DCMoGHxnJzD7zNJXWZ0ZAE5odyig=";
-    aarch64-linux = "sha256-vIAy/2FNIZINyfYedvAsvmXntcvzeCilDsoLtTDDE8c=";
-    x86_64-darwin = "sha256-1nqAaU6zQ4cMmYBDffNpeO6cPQqwx4efZGSPX6fRRZA=";
-    aarch64-darwin = "sha256-TjPOr7+GbEyE8s3XZNczkjAzlEhz9Gd47nhU6rQiga4=";
+    x86_64-linux = "sha256-b2mLg+7xoEZv3JTKaGcyHdwIWvKg/nKbPLEBJIOZIRE=";
+    aarch64-linux = "sha256-C4zY1VIVXGJsJwpuMkHh7J7RfZxq6nbkRkgu3Qnv0NQ=";
+    x86_64-darwin = "sha256-/lMLCAnFePovf1qTJhfsrEthOR8WRNaqjL2tEpdxY2s=";
+    aarch64-darwin = "sha256-B6n9j68Ddf4czLaRFVCF2gIEQqxw4nM4yruSWSLi7xo=";
   }.${system} or throwSystem;
 
   bin = "$out/bin/codeium_language_server";
@@ -24,7 +24,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "codeium";
-  version = "1.4.26";
+  version = "1.6.9";
   src = fetchurl {
     name = "${finalAttrs.pname}-${finalAttrs.version}.gz";
     url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${finalAttrs.version}/language_server_${plat}.gz";
