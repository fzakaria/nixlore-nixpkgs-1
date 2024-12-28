From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytile: 2023.12.0 -> 2024.12.0
Date: Sat, 28 Dec 2024 10:05:13 +0000
Message-ID: <368770.patch.db4d481ae1c1@nixpkgs.nixlore.dev>
In-Reply-To: <368770@nixpkgs.nixlore.dev>
References: <368770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368770/commits/db4d481ae1c1180b1f86aaf9fc6ae76fae6ad1ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bachya/pytile/compare/refs/tags/2023.12.0...2024.12.0

Changelog: https://github.com/bachya/pytile/releases/tag/2024.12.0
---
 pkgs/development/python-modules/pytile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytile/default.nix b/pkgs/development/python-modules/pytile/default.nix
index ab61021b10c3..b97c36358dd1 100644
--- a/pkgs/development/python-modules/pytile/default.nix
+++ b/pkgs/development/python-modules/pytile/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pytile";
-  version = "2023.12.0";
+  version = "2024.12.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.10";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "bachya";
     repo = "pytile";
     rev = "refs/tags/${version}";
-    hash = "sha256-oHOeEaqkh+RjhpdQ5v1tFhaS6gUzl8UzDGnPLNRY90c=";
+    hash = "sha256-6vcFGMj7E1xw01yHOq/WDpqMxd7OIiRBCmw5LForAR0=";
   };
 
   nativeBuildInputs = [ poetry-core ];
