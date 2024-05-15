From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage-vnetif: 0.6.0 -> 0.6.2
Date: Wed, 15 May 2024 17:22:15 +0000
Message-ID: <312002.patch.c52211ca5ead@nixpkgs.nixlore.dev>
In-Reply-To: <312002@nixpkgs.nixlore.dev>
References: <312002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312002/commits/c52211ca5ead0c8c8f4ac4a83065fd323ee3c974
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mirage-vnetif/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage-vnetif/default.nix b/pkgs/development/ocaml-modules/mirage-vnetif/default.nix
index 94b5f39820fa..7692f9769255 100644
--- a/pkgs/development/ocaml-modules/mirage-vnetif/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-vnetif/default.nix
@@ -6,14 +6,14 @@
 
 buildDunePackage rec {
   pname = "mirage-vnetif";
-  version = "0.6.0";
+  version = "0.6.2";
 
   minimalOCamlVersion = "4.06";
   duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
-    hash = "sha256-fzRoNFqdnj4Ke+eNdo5crvbnKDx6/+dQyu+K3rD5dYw=";
+    hash = "sha256-SorcrPRhhCYhHasLQGHvTtLo229/3xVB6f7/XOlFRSI=";
   };
 
   propagatedBuildInputs = [
