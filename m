From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.owl: 1.1 -> 1.2
Date: Wed, 25 Dec 2024 01:40:56 +0000
Message-ID: <368044.patch.5d651836bb7a@nixpkgs.nixlore.dev>
In-Reply-To: <368044@nixpkgs.nixlore.dev>
References: <368044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368044/commits/5d651836bb7ad2a7402ad1188a7c08768d89f64f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/owl-base/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/owl-base/default.nix b/pkgs/development/ocaml-modules/owl-base/default.nix
index 2c9eb60a1893..3efb1bf546a1 100644
--- a/pkgs/development/ocaml-modules/owl-base/default.nix
+++ b/pkgs/development/ocaml-modules/owl-base/default.nix
@@ -6,13 +6,13 @@
 
 buildDunePackage rec {
   pname = "owl-base";
-  version = "1.1";
+  version = "1.2";
 
   duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/owlbarn/owl/releases/download/${version}/owl-${version}.tbz";
-    hash = "sha256-mDYCZ2z33VTEvc6gV4JTecIXA/vHIWuU37BADGl/yog=";
+    hash = "sha256-OBei5DkZIsiiIltOM8qV2mgJJGmU5r8pGjAMgtjKxsU=";
   };
 
   minimalOCamlVersion = "4.10";
