From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ocplib-simplex:_0.5_=E2=86=92_0.5.1?=
Date: Fri, 13 Dec 2024 06:21:26 +0000
Message-ID: <364808.patch.621b93f354d7@nixpkgs.nixlore.dev>
In-Reply-To: <364808@nixpkgs.nixlore.dev>
References: <364808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364808/commits/621b93f354d7bd74f0cd67c37d858d6c29e973b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ded42bbe5c636264be7421fc1484024423fa8600)
---
 .../ocaml-modules/ocplib-simplex/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocplib-simplex/default.nix b/pkgs/development/ocaml-modules/ocplib-simplex/default.nix
index 930c78fb163d..74ca96b18661 100644
--- a/pkgs/development/ocaml-modules/ocplib-simplex/default.nix
+++ b/pkgs/development/ocaml-modules/ocplib-simplex/default.nix
@@ -1,17 +1,17 @@
-{ lib, fetchFromGitHub, buildDunePackage, logs, num }:
+{ lib, fetchFromGitHub, buildDunePackage, logs, zarith }:
 
 buildDunePackage rec {
   pname = "ocplib-simplex";
-  version = "0.5";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
-    owner = "OCamlPro-Iguernlala";
+    owner = "OCamlPro";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-sy5QUmghG28tXlwbKWx3PpBGTtzXarTSzd1WLSYyvbc=";
+    hash = "sha256-fLTht+TlyJIsIAsRLmmkFKsnbSeW3BgyAyURFdnGfko=";
   };
 
-  propagatedBuildInputs = [ logs num ];
+  propagatedBuildInputs = [ logs zarith ];
 
   doCheck = true;
 
