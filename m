From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pratter: 3.0.0 -> 5.0.1
Date: Mon, 22 Apr 2024 05:54:30 +0000
Message-ID: <305916.patch.e2a83d213174@nixpkgs.nixlore.dev>
In-Reply-To: <305916@nixpkgs.nixlore.dev>
References: <305916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305916/commits/e2a83d213174f3e4e0469e545ede33c780b12723
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pratter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pratter/default.nix b/pkgs/development/ocaml-modules/pratter/default.nix
index 9c680b3ce742..a94883a82b90 100644
--- a/pkgs/development/ocaml-modules/pratter/default.nix
+++ b/pkgs/development/ocaml-modules/pratter/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildDunePackage rec {
-  version = "3.0.0";
+  version = "5.0.1";
   pname = "pratter";
 
   minimalOCamlVersion = "4.08";
@@ -19,7 +19,7 @@ buildDunePackage rec {
     owner = "koizel";
     repo = "pratter";
     tag = version;
-    hash = "sha256-O9loVYPJ9xoYf221vBbclqNNq2AA3ImUFGHxtfK3Jwc=";
+    hash = "sha256-Ib7EplEvOuYcAS9cfzo5994SqCv2eiysLekYfH09IMw=";
   };
 
   propagatedBuildInputs = [ camlp-streams ];
