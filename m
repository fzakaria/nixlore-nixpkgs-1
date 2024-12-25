From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py4j: 0.10.9.7 -> 0.10.9.8
Date: Wed, 25 Dec 2024 21:37:06 +0000
Message-ID: <368206.patch.fc6ed6544d21@nixpkgs.nixlore.dev>
In-Reply-To: <368206@nixpkgs.nixlore.dev>
References: <368206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368206/commits/fc6ed6544d21bfcdad300a61373632ce43b24e7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py4j/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py4j/default.nix b/pkgs/development/python-modules/py4j/default.nix
index 9433dbdf37e3..a6018280d6fb 100644
--- a/pkgs/development/python-modules/py4j/default.nix
+++ b/pkgs/development/python-modules/py4j/default.nix
@@ -7,12 +7,12 @@
 buildPythonPackage rec {
   pname = "py4j";
 
-  version = "0.10.9.7";
+  version = "0.10.9.8";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-C25TFbs62lz2KsZR0Qe7LrwC3vPe6dlUjjuqxkTqjbs=";
+    hash = "sha256-evqA2+QFmFEYEZ7EfdXaldsqfW42f79d7lvZSYMtC3U=";
   };
 
   # No tests in archive
