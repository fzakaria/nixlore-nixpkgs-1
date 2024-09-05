From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.caqti: 2.1.1 -> 2.1.2
Date: Thu, 05 Sep 2024 01:37:09 +0000
Message-ID: <339676.patch.70b41b8be4a5@nixpkgs.nixlore.dev>
In-Reply-To: <339676@nixpkgs.nixlore.dev>
References: <339676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339676/commits/70b41b8be4a5958d10d470d8d6d31d9f441cda6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/caqti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/caqti/default.nix b/pkgs/development/ocaml-modules/caqti/default.nix
index 218f4cf3c120..f379d8600520 100644
--- a/pkgs/development/ocaml-modules/caqti/default.nix
+++ b/pkgs/development/ocaml-modules/caqti/default.nix
@@ -15,13 +15,13 @@
 
 buildDunePackage rec {
   pname = "caqti";
-  version = "2.1.1";
+  version = "2.1.2";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/paurkedal/ocaml-caqti/releases/download/v${version}/caqti-v${version}.tbz";
-    hash = "sha256-SDpTX0HiZBkX/BgyzkrRX/w/ToKDsbMBiiYXNJWDCQo=";
+    hash = "sha256-uk39X/lDdrXgA/aCQQt7OzksC7qgJTZ5/nZxwuB+iVs=";
   };
 
   buildInputs = [ dune-site ];
