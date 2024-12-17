From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.cppo:_1.6.9_=E2=86=92_1.8.0?=
Date: Tue, 17 Dec 2024 10:43:55 +0000
Message-ID: <365875.patch.19a9769b6fb7@nixpkgs.nixlore.dev>
In-Reply-To: <365875@nixpkgs.nixlore.dev>
References: <365875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365875/commits/19a9769b6fb70396eb998f11cb03f1139b4f4c93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 670ae1243cc5d4c53ef6e5b78b4ecb430fa10fec)
---
 pkgs/development/tools/ocaml/cppo/default.nix | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/ocaml/cppo/default.nix b/pkgs/development/tools/ocaml/cppo/default.nix
index d695fab420e0..b425dc1ab83b 100644
--- a/pkgs/development/tools/ocaml/cppo/default.nix
+++ b/pkgs/development/tools/ocaml/cppo/default.nix
@@ -26,18 +26,16 @@ in
 
 if lib.versionAtLeast ocaml.version "4.02" then
 
-  buildDunePackage rec {
-    inherit pname;
-    version = "1.6.9";
-
-    duneVersion = "3";
-
-    src = fetchFromGitHub {
-      owner = "ocaml-community";
-      repo = pname;
-      rev = "v${version}";
-      sha256 = "sha256-NdN2QnVRfRq9hEcSAnO2Wha7icDlf2Zg4JQqoEWmErE=";
-    };
+buildDunePackage rec {
+  inherit pname;
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "ocaml-community";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-+HnAGM+GddYJK0RCvKrs+baZS+1o8Yq+/cVa3U3nFWg=";
+  };
 
     doCheck = true;
 
