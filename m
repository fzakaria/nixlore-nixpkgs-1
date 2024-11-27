From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocaml:_5.2.0_=E2=86=92_5.2.1?=
Date: Wed, 27 Nov 2024 19:17:02 +0000
Message-ID: <359654.patch.3644671b5b19@nixpkgs.nixlore.dev>
In-Reply-To: <359654@nixpkgs.nixlore.dev>
References: <359654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359654/commits/3644671b5b19b0f2ffc14f5c0424fe15c40f8598
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/5.2.nix    | 4 ++--
 pkgs/development/tools/ocaml/merlin/4.x.nix | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/5.2.nix b/pkgs/development/compilers/ocaml/5.2.nix
index 5a0c2783207a..b2789fe39de3 100644
--- a/pkgs/development/compilers/ocaml/5.2.nix
+++ b/pkgs/development/compilers/ocaml/5.2.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   major_version = "5";
   minor_version = "2";
-  patch_version = "0";
-  sha256 = "sha256-L0v0efUUefm/jH8WlKbqcza793T0rW2mtZ0a1JOd2Kc=";
+  patch_version = "1";
+  sha256 = "sha256-Bs2noj15wdOzazqnKDpe1YeY3dhx8sJpcSYR3Gn1c7I=";
 }
diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index b15668269494..4a5f571332d6 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -25,6 +25,7 @@
     "5.1.0" = "4.17.1-501";
     "5.1.1" = "4.17.1-501";
     "5.2.0" = "5.2.1-502";
+    "5.2.1" = "5.2.1-502";
   }."${ocaml.version}"
 }:
 
