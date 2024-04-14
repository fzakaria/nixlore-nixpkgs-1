From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] rstcheck: rename typer's optional dependencies
Date: Sun, 14 Apr 2024 20:25:09 +0000
Message-ID: <304105.patch.2df6e26c355b@nixpkgs.nixlore.dev>
In-Reply-To: <304105@nixpkgs.nixlore.dev>
References: <304105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304105/commits/2df6e26c355bc8216f631861260e097f2459d3cc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rstcheck/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
index 91f58f134710..9752397bad38 100644
--- a/pkgs/development/python-modules/rstcheck/default.nix
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     types-docutils
     pydantic
     typer
-  ] ++ typer.optional-dependencies.all;
+  ] ++ typer.optional-dependencies.standard;
 
   nativeCheckInputs = [ pytestCheckHook ];
 
