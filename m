From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pymunk: 6.5.2 -> 6.9.0
Date: Wed, 06 Nov 2024 23:10:57 +0000
Message-ID: <354101.patch.bfff86f9a0d3@nixpkgs.nixlore.dev>
In-Reply-To: <354101@nixpkgs.nixlore.dev>
References: <354101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354101/commits/bfff86f9a0d3312bb1c6e4f79ab19dd80f5682fd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymunk/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymunk/default.nix b/pkgs/development/python-modules/pymunk/default.nix
index 212e8e54dd24..1bd747f85eb5 100644
--- a/pkgs/development/python-modules/pymunk/default.nix
+++ b/pkgs/development/python-modules/pymunk/default.nix
@@ -12,15 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pymunk";
-  version = "6.5.2";
+  version = "6.9.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    extension = "zip";
-    hash = "sha256-AV6upaZcnbKmQm9tTItRB6LpckappjdHvMH/awn/KeE=";
+    hash = "sha256-dl98VhqFmhtWW8UXpHzDmS1iWOhg+RdMUzAzwhivY8M=";
   };
 
   propagatedBuildInputs = [ cffi ];
