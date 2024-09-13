From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.brr:_0.0.6_=E2=86=92_0.0.7?=
Date: Fri, 13 Sep 2024 19:01:11 +0000
Message-ID: <341645.patch.88f8c2e18694@nixpkgs.nixlore.dev>
In-Reply-To: <341645@nixpkgs.nixlore.dev>
References: <341645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341645/commits/88f8c2e1869414e9b091228af65a32567caab1a3
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/brr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/brr/default.nix b/pkgs/development/ocaml-modules/brr/default.nix
index e010bedebb0e..7dd46af26cb4 100644
--- a/pkgs/development/ocaml-modules/brr/default.nix
+++ b/pkgs/development/ocaml-modules/brr/default.nix
@@ -6,10 +6,10 @@
 
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-brr";
-  version = "0.0.6";
+  version = "0.0.7";
   src = fetchurl {
     url = "https://erratique.ch/software/brr/releases/brr-${version}.tbz";
-    hash = "sha256-paYZlzujXsG1S+s/4/kAPBlDuV1Ljorw7okAu4qaAV0=";
+    hash = "sha256-rcWuW6avI/RJZNAlxKOsPSEtDQZ1hb51oKpSk3iG7oY=";
   };
   buildInputs = [ ocaml findlib ocamlbuild topkg ];
   propagatedBuildInputs = [ js_of_ocaml-compiler js_of_ocaml-toplevel ];
