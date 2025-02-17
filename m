From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-crunch: 3.3.1 -> 4.0.0
Date: Mon, 17 Feb 2025 14:21:47 +0000
Message-ID: <382835.patch.ce5c54420b3c@nixpkgs.nixlore.dev>
In-Reply-To: <382835@nixpkgs.nixlore.dev>
References: <382835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382835/commits/ce5c54420b3cd8aa681ee4b5a7267d220d9b4337
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/crunch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/crunch/default.nix b/pkgs/development/tools/ocaml/crunch/default.nix
index 0af8cb6a9133..959a5c0b02f2 100644
--- a/pkgs/development/tools/ocaml/crunch/default.nix
+++ b/pkgs/development/tools/ocaml/crunch/default.nix
@@ -10,13 +10,13 @@
 buildDunePackage rec {
 
   pname = "crunch";
-  version = "3.3.1";
+  version = "4.0.0";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-crunch/releases/download/v${version}/crunch-${version}.tbz";
-    sha256 = "sha256-LFug1BELy7dzHLpOr7bESnSHw/iMGtR0AScbaf+o7Wo=";
+    sha256 = "sha256-k5uNESntbGNMsPnMxvbUSqFwPNBc5gkfLuKgFilEuJs=";
   };
 
   buildInputs = [ cmdliner ];
