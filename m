From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vault-bin: 1.18.4 -> 1.19.0
Date: Thu, 06 Mar 2025 00:10:33 +0000
Message-ID: <387444.patch.2ae5c8fc3818@nixpkgs.nixlore.dev>
In-Reply-To: <387444@nixpkgs.nixlore.dev>
References: <387444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387444/commits/2ae5c8fc38182f4e07110ee92d25038996c6c78e
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault-bin/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/va/vault-bin/package.nix b/pkgs/by-name/va/vault-bin/package.nix
index d8c28727e81f..98520027e710 100644
--- a/pkgs/by-name/va/vault-bin/package.nix
+++ b/pkgs/by-name/va/vault-bin/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vault-bin";
-  version = "1.18.4";
+  version = "1.19.0";
 
   src =
     let
@@ -20,11 +20,11 @@ stdenv.mkDerivation rec {
         aarch64-darwin = "darwin_arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-rQXtyxaM1OOF54kIeIWHEwaXYbJyHhuruH+kOSZ/6zc=";
-        aarch64-linux = "sha256-Bqg3UE8CXplJiYK9YKwAy88unZWmWus5IgQS4Bh0ODA=";
-        i686-linux = "sha256-qVEueQ00gqAEbOI4ThcU7vZu8TL4oeBDarOtOkSaGvY=";
-        x86_64-darwin = "sha256-tCTnOHmLaa2uTOr9ju0QHN/LexAoBlCUMrEXPLc2LJ4=";
-        aarch64-darwin = "sha256-sbwVOxMNCq1wcAT4PcDlu9HEsrPphLE2L87zZqfAg8M=";
+        x86_64-linux = "sha256-1QXjiNcsP1VXpdIHfxHhmQ9fKjC9KiL3aPlydOqQKSE=";
+        aarch64-linux = "sha256-A/djXSdRczmMx7zkl4kdRGhjaLMZntNrNGqdodtk7Mg=";
+        i686-linux = "sha256-tHxOm4GhXdY1Spsl/KG/f51rEf0JuNFgzYjjLcUqPhI=";
+        x86_64-darwin = "sha256-Ol+agetME0SeybLSYIJjGRTcsGHvQ7Tk/VqdCyGuZGs=";
+        aarch64-darwin = "sha256-udk7KkrJmuPeOFCuX62yPs+5b9qMYMriO68JurV5c9Y=";
       };
     in
     fetchzip {
