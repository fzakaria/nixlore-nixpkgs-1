From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pp: 1.2.0 -> 2.0.0
Date: Mon, 16 Sep 2024 14:35:50 +0000
Message-ID: <342319.patch.dd3f6a728a2a@nixpkgs.nixlore.dev>
In-Reply-To: <342319@nixpkgs.nixlore.dev>
References: <342319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342319/commits/dd3f6a728a2a69c5d618d0be11fa7a8a4b7b26ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pp/default.nix b/pkgs/development/ocaml-modules/pp/default.nix
index 19f446ad85d5..8ae65aa98455 100644
--- a/pkgs/development/ocaml-modules/pp/default.nix
+++ b/pkgs/development/ocaml-modules/pp/default.nix
@@ -2,12 +2,12 @@
 
 buildDunePackage rec {
   pname = "pp";
-  version = "1.2.0";
+  version = "2.0.0";
 
   src = fetchurl {
     url =
       "https://github.com/ocaml-dune/pp/releases/download/${version}/pp-${version}.tbz";
-    hash = "sha256-pegiVzxVr7Qtsp7FbqzR8qzY9lzy3yh44pHeN0zmkJw=";
+    hash = "sha256-hlE1FRiwkrSi3vTggXHCdhUvkvtqhKixm2uSnM20RBk=";
   };
 
   duneVersion = "3";
