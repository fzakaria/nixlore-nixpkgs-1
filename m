From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_ocamlPackages.z3:_require_OCaml_=E2=89=A5_4.08?=
Date: Sat, 11 Jan 2025 10:02:32 +0000
Message-ID: <372893.patch.ba4ea7e96567@nixpkgs.nixlore.dev>
In-Reply-To: <372893@nixpkgs.nixlore.dev>
References: <372893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372893/commits/ba4ea7e965671ddc503b3067cac97e1e1c6b9c2d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/z3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/z3/default.nix b/pkgs/development/ocaml-modules/z3/default.nix
index 39f893d41876..036c528de572 100644
--- a/pkgs/development/ocaml-modules/z3/default.nix
+++ b/pkgs/development/ocaml-modules/z3/default.nix
@@ -7,7 +7,7 @@
   z3,
 }:
 
-if lib.versionOlder ocaml.version "4.07" then
+if lib.versionOlder ocaml.version "4.08" then
   throw "z3 is not available for OCaml ${ocaml.version}"
 else
 
