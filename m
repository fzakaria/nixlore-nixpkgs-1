From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ocaml=5Fintrinsics:_propagate_its_?= =?utf-8?q?=E2=80=9Ckernel=E2=80=9D_dependency?=
Date: Fri, 13 Jun 2025 19:22:42 +0000
Message-ID: <416523.patch.4546755afccc@nixpkgs.nixlore.dev>
In-Reply-To: <416523@nixpkgs.nixlore.dev>
References: <416523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416523/commits/4546755afccc49cbc1340df898463e697d0ca94a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1c74a4bfe477554d0601f7aa6000ec0cbc6c2fa)
---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index 0b5deb52d946..34ede80d771c 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -935,6 +935,8 @@ with self;
     meta.description = "A library of intrinsics for OCaml";
     buildInputs = [
       dune-configurator
+    ];
+    propagatedBuildInputs = [
       ocaml_intrinsics_kernel
     ];
   };
