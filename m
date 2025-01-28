From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] python3Packages.cppyy: reformat packages with nixfmt
Date: Tue, 28 Jan 2025 10:32:39 +0000
Message-ID: <377524.patch.28e13a55c688@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/28e13a55c688aa9935fc407e3b5efb9d09c1310b
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cppyy-cling/default.nix           | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cppyy-cling/default.nix b/pkgs/development/python-modules/cppyy-cling/default.nix
index a6408c27233e..644f9ce8b390 100644
--- a/pkgs/development/python-modules/cppyy-cling/default.nix
+++ b/pkgs/development/python-modules/cppyy-cling/default.nix
@@ -35,11 +35,13 @@ buildPythonPackage rec {
       cern-root
     ];
 
-  nativeBuildInputs = [
-    cmake
-  ] ++ (lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.DarwinTools
-  ]);
+  nativeBuildInputs =
+    [
+      cmake
+    ]
+    ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.DarwinTools
+    ]);
 
   propagatedBuildInputs = [
     setuptools
