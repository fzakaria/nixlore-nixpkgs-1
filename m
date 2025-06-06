From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.dvc-gs: 3.0.1 -> 3.0.2
Date: Fri, 06 Jun 2025 13:24:23 +0000
Message-ID: <414520.patch.b379e5566b8e@nixpkgs.nixlore.dev>
In-Reply-To: <414520@nixpkgs.nixlore.dev>
References: <414520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414520/commits/b379e5566b8ee9eb3ca6a1d9cd9692a5a9b44114
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iterative/dvc-gs/releases/tag/3.0.2
---
 pkgs/development/python-modules/dvc-gs/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-gs/default.nix b/pkgs/development/python-modules/dvc-gs/default.nix
index e0894715e736..4df57143e949 100644
--- a/pkgs/development/python-modules/dvc-gs/default.nix
+++ b/pkgs/development/python-modules/dvc-gs/default.nix
@@ -9,12 +9,13 @@
 
 buildPythonPackage rec {
   pname = "dvc-gs";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5UMKKX+4GCNm98S8kQsasQTY5cwi9hGhm84FFl3/7NQ=";
+    pname = "dvc_gs";
+    inherit version;
+    hash = "sha256-c5aTwNglCjkHS6Fsfc51K7Wn/5NEQtYIH/z9ftkxO5o=";
   };
 
   # Prevent circular dependency
