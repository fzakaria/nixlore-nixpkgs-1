From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyipma: 3.0.7 -> 3.0.8
Date: Sat, 28 Dec 2024 10:08:36 +0000
Message-ID: <368773.patch.abbf0eacccce@nixpkgs.nixlore.dev>
In-Reply-To: <368773@nixpkgs.nixlore.dev>
References: <368773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368773/commits/abbf0eacccce36dd1919b8677935da7b9d6fac2e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dgomes/pyipma/compare/refs/tags/3.0.7...3.0.8

Changelog: https://github.com/dgomes/pyipma/releases/tag/3.0.8
---
 pkgs/development/python-modules/pyipma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyipma/default.nix b/pkgs/development/python-modules/pyipma/default.nix
index f6df4bf93272..15ac5795c117 100644
--- a/pkgs/development/python-modules/pyipma/default.nix
+++ b/pkgs/development/python-modules/pyipma/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pyipma";
-  version = "3.0.7";
+  version = "3.0.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "dgomes";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-a6UXc8XLZhSyUb8AxnXoPgiyP004GQfuapRmVeOaFQU=";
+    hash = "sha256-iz47BeBiSXIN/rZNOjuZYTFTIm0WAUg8cy0xV20gdwk=";
   };
 
   propagatedBuildInputs = [
