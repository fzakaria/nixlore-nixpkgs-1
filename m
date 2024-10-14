From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_yojson_conv: 0.15.1 -> 0.17.0
Date: Mon, 14 Oct 2024 02:12:34 +0000
Message-ID: <348404.patch.98633af8a339@nixpkgs.nixlore.dev>
In-Reply-To: <348404@nixpkgs.nixlore.dev>
References: <348404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348404/commits/98633af8a339d2e0caa1ae570826425c6f0ba9ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_yojson_conv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_yojson_conv/default.nix b/pkgs/development/ocaml-modules/ppx_yojson_conv/default.nix
index 11bbb63b59ca..89d32e181bc3 100644
--- a/pkgs/development/ocaml-modules/ppx_yojson_conv/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_yojson_conv/default.nix
@@ -8,15 +8,15 @@
 }:
 buildDunePackage rec {
   pname = "ppx_yojson_conv";
-  version = "0.15.1";
+  version = "0.17.0";
   duneVersion = "3";
-  minimalOCamlVersion = "4.08.0";
+  minimalOCamlVersion = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "janestreet";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-lSOUSMVgsRiArEhFTKpAj2yFBPbtaIc/SxdPA+24xXs=";
+    sha256 = "sha256-O7t6Bq23C4avBD1ef1DFL+QopZt3ZzHYAcdapF16cGY=";
   };
 
   propagatedBuildInputs = [
