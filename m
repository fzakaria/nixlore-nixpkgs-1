From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.docstring-parser: 0.15 -> 0.16
Date: Tue, 29 Oct 2024 22:21:52 +0000
Message-ID: <352217.patch.f9d0de7fccd2@nixpkgs.nixlore.dev>
In-Reply-To: <352217@nixpkgs.nixlore.dev>
References: <352217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352217/commits/f9d0de7fccd2eae95ddcdb099aca4e3938b21bef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rr-/docstring_parser/compare/refs/tags/0.15...0.16

Changelog: https://github.com/rr-/docstring_parser/blob/0.16/CHANGELOG.md
---
 pkgs/development/python-modules/docstring-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docstring-parser/default.nix b/pkgs/development/python-modules/docstring-parser/default.nix
index d1a06935e0fd..cd317a2c1f1f 100644
--- a/pkgs/development/python-modules/docstring-parser/default.nix
+++ b/pkgs/development/python-modules/docstring-parser/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "docstring-parser";
-  version = "0.15";
+  version = "0.16";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "rr-";
     repo = "docstring_parser";
     rev = "refs/tags/${version}";
-    hash = "sha256-rnDitZn/xI0I9KMQv6gxzVYevWUymDgyFETjAnRlEHw=";
+    hash = "sha256-xwV+mgCOC/MyCqGELkJVqQ3p2g2yw/Ieomc7k0HMXms=";
   };
 
   nativeBuildInputs = [ poetry-core ];
