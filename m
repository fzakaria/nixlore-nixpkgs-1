From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.psycopg2: 2.9.9 -> 2.9.10
Date: Sat, 14 Dec 2024 03:23:30 +0000
Message-ID: <365094.patch.08a43ffc56a2@nixpkgs.nixlore.dev>
In-Reply-To: <365094@nixpkgs.nixlore.dev>
References: <365094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365094/commits/08a43ffc56a21f370b3cb378af1bcf441b36c25f
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psycopg2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
index aaab94547a02..5b8501a29cdb 100644
--- a/pkgs/development/python-modules/psycopg2/default.nix
+++ b/pkgs/development/python-modules/psycopg2/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "psycopg2";
-  version = "2.9.9";
+  version = "2.9.10";
   format = "setuptools";
 
   # Extension modules don't work well with PyPy. Use psycopg2cffi instead.
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0UVL3pP7HiJBZoEWlNYA50ZDDABvuwMeoG7MLqQb8VY=";
+    hash = "sha256-EuwLQLAnP5UpYjPodQRBM5KY5qVy9wOdpbJg48i2DhE=";
   };
 
   postPatch = ''
