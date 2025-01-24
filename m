From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.snakeviz: 2.2.0 -> 2.2.2
Date: Fri, 24 Jan 2025 15:35:53 +0000
Message-ID: <376422.patch.2694413d368f@nixpkgs.nixlore.dev>
In-Reply-To: <376422@nixpkgs.nixlore.dev>
References: <376422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376422/commits/2694413d368f12ff117f5c4710c7874965f2939e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jiffyclub/snakeviz/compare/refs/tags/v2.2.0...v2.2.2

Changelog: https://github.com/jiffyclub/snakeviz/blob/v2.2.2/CHANGES.rst
---
 pkgs/development/python-modules/snakeviz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snakeviz/default.nix b/pkgs/development/python-modules/snakeviz/default.nix
index 3be2c89c5ac9..4c9310e7c97d 100644
--- a/pkgs/development/python-modules/snakeviz/default.nix
+++ b/pkgs/development/python-modules/snakeviz/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "snakeviz";
-  version = "2.2.0";
+  version = "2.2.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "jiffyclub";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-tW1zUfCgOGQ8TjrKo2lBzGb0MSe25dP0/P9Q6x3736E=";
+    hash = "sha256-s/OATRnkooucRkLer5A66X9xDEA7aKNo+c10m1N7Guw=";
   };
 
   nativeBuildInputs = [ setuptools ];
