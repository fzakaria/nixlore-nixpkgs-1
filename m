From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gprof2dot: 2024.06.06 -> 2025.04.14
Date: Tue, 15 Apr 2025 00:54:27 +0000
Message-ID: <398732.patch.9da25de3c482@nixpkgs.nixlore.dev>
In-Reply-To: <398732@nixpkgs.nixlore.dev>
References: <398732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398732/commits/9da25de3c4824ff3b7720880dcacbd400e2f972f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gprof2dot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gprof2dot/default.nix b/pkgs/development/python-modules/gprof2dot/default.nix
index 1e58dac7200c..da3fb9513442 100644
--- a/pkgs/development/python-modules/gprof2dot/default.nix
+++ b/pkgs/development/python-modules/gprof2dot/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "gprof2dot";
-  version = "2024.06.06";
+  version = "2025.04.14";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "jrfonseca";
     repo = "gprof2dot";
     tag = version;
-    hash = "sha256-6TTshVbfYh/2Ss1uysGW0nxmNQdIiAhe4LldMS7hpCo=";
+    hash = "sha256-kX/DCXO/qwm1iF44gG7aBSUpG4Vf2Aer0zwrtq4YNHo=";
   };
 
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ graphviz ]}" ];
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     description = "Python script to convert the output from many profilers into a dot graph";
     mainProgram = "gprof2dot";
     homepage = "https://github.com/jrfonseca/gprof2dot";
-    changelog = "https://github.com/jrfonseca/gprof2dot/releases/tag/${version}";
+    changelog = "https://github.com/jrfonseca/gprof2dot/releases/tag/${src.tag}";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ pmiddend ];
   };
