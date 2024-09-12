From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ufmt: 2.7.0 -> 2.7.2
Date: Thu, 12 Sep 2024 08:29:36 +0000
Message-ID: <341339.patch.e441eb251623@nixpkgs.nixlore.dev>
In-Reply-To: <341339@nixpkgs.nixlore.dev>
References: <341339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341339/commits/e441eb2516234bbe8dcb989801ee78f9aa97ec50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/omnilib/ufmt/compare/refs/tags/v2.7.0...v2.7.2

Changelog: https://github.com/omnilib/ufmt/blob/2.7.2/CHANGELOG.md
---
 pkgs/development/python-modules/ufmt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ufmt/default.nix b/pkgs/development/python-modules/ufmt/default.nix
index e494d280ed72..9ee19bff8eab 100644
--- a/pkgs/development/python-modules/ufmt/default.nix
+++ b/pkgs/development/python-modules/ufmt/default.nix
@@ -19,16 +19,16 @@
 
 buildPythonPackage rec {
   pname = "ufmt";
-  version = "2.7.0";
+  version = "2.7.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "omnilib";
     repo = "ufmt";
     rev = "refs/tags/v${version}";
-    hash = "sha256-hIbzW7yDqk8siob+RhcnbOonkl+67sl/IGHimIeMM+Q=";
+    hash = "sha256-nWdGaW/RlU6kV2ORKpVuJ634QoemhZR2zdcOOO1W9Wk=";
   };
 
   build-system = [ flit-core ];
