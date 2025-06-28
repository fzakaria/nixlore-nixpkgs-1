From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.evolutionhttp: 0.0.18 -> 0.0.19
Date: Sat, 28 Jun 2025 13:41:42 +0000
Message-ID: <420762.patch.9157a55c8bee@nixpkgs.nixlore.dev>
In-Reply-To: <420762@nixpkgs.nixlore.dev>
References: <420762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420762/commits/9157a55c8beeb8650d2e0e10da698b33efc2229f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evolutionhttp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/evolutionhttp/default.nix b/pkgs/development/python-modules/evolutionhttp/default.nix
index bb9151973627..446fa362d497 100644
--- a/pkgs/development/python-modules/evolutionhttp/default.nix
+++ b/pkgs/development/python-modules/evolutionhttp/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "evolutionhttp";
-  version = "0.0.18";
+  version = "0.0.19";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LZ9IQJ2qVdCbhOECbPOjikeJA0aGKLdZURG6tjIrkT4=";
+    hash = "sha256-VhWYhkrZVUDu1I6ZZTZlTUhNfpma29tEYBLoT7xBd1M=";
   };
 
   build-system = [ hatchling ];
