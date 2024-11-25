From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.eio:_1.1_=E2=86=92_1.2?=
Date: Mon, 25 Nov 2024 16:30:39 +0000
Message-ID: <359041.patch.8feaa746ac35@nixpkgs.nixlore.dev>
In-Reply-To: <359041@nixpkgs.nixlore.dev>
References: <359041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359041/commits/8feaa746ac35a9707a96c778fae41d3222c62977
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af64a865e434a266032beabaaa1e00222cc16d8e)
---
 pkgs/development/ocaml-modules/eio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
index 3b3c728fb0c3..422f3449f1e6 100644
--- a/pkgs/development/ocaml-modules/eio/default.nix
+++ b/pkgs/development/ocaml-modules/eio/default.nix
@@ -1,6 +1,6 @@
 { lib
 , ocaml
-, version ? if lib.versionAtLeast ocaml.version "5.1" then "1.1" else "0.12"
+, version ? if lib.versionAtLeast ocaml.version "5.1" then "1.2" else "0.12"
 , buildDunePackage
 , bigstringaf
 , cstruct
@@ -23,9 +23,9 @@ let
       minimalOCamlVersion = "5.0";
       hash = "sha256-2EhHzoX/t4ZBSWrSS+PGq1zCxohc7a1q4lfsrFnZJqA=";
     };
-    "1.1" = {
+    "1.2" = {
       minimalOCamlVersion = "5.1";
-      hash = "sha256-NGEEiEB38UCzV04drMwCISlgxu/reTyAPj5ri6/qD6s=";
+      hash = "sha256-N5LpEr2NSUuy449zCBgl5NISsZcM8sHxspZsqp/WvEA=";
     };
   }."${version}";
 in
