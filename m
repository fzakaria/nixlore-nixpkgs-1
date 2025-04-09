From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_01/10]_ocamlPackages.cohttp-async:_require_OCaml_?= =?utf-8?q?=E2=89=A5_4.14?=
Date: Wed, 09 Apr 2025 20:37:08 +0000
Message-ID: <397478.patch.99c389ef8855@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478/commits/99c389ef8855f451a8fea2555546ad3b9b0d20dc
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/async.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
index 93a040b6ec74..9a3b1b0e8923 100644
--- a/pkgs/development/ocaml-modules/cohttp/async.nix
+++ b/pkgs/development/ocaml-modules/cohttp/async.nix
@@ -28,7 +28,7 @@ buildDunePackage {
     src
     ;
 
-  duneVersion = "3";
+  minimalOCamlVersion = "4.14";
 
   buildInputs = [ ppx_sexp_conv ];
 
