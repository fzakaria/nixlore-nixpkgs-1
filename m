From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ballerina: 2201.13.4 -> 2201.14.2
Date: Wed, 12 Feb 2025 12:58:16 +0000
Message-ID: <381444.patch.a80a05c0ae7e@nixpkgs.nixlore.dev>
In-Reply-To: <381444@nixpkgs.nixlore.dev>
References: <381444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381444/commits/a80a05c0ae7ea9ecddf7ffd6ebebf8546b978eb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/ballerina/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/ballerina/package.nix b/pkgs/by-name/ba/ballerina/package.nix
index f4f9bd8cdc79..329154170a39 100644
--- a/pkgs/by-name/ba/ballerina/package.nix
+++ b/pkgs/by-name/ba/ballerina/package.nix
@@ -10,7 +10,7 @@
   openjdk21_headless,
 }:
 let
-  version = "2201.13.4";
+  version = "2201.14.2";
   codeName = "swan-lake";
   openjdk = openjdk21_headless;
 in
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://dist.ballerina.io/downloads/${version}/ballerina-${version}-${codeName}.zip";
-    hash = "sha256-te7ZW9CISAg0ahkFBBWW2Q6pkB9jXGNBDHw6slX2V/E=";
+    hash = "sha256-LLyMMayHXBuHVnMqeiXPZySgGGfsf3zVEq2h6jb6/t8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
