From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.pydantic-extra-types: 2.6.0 -> 2.7.0
Date: Sun, 02 Jun 2024 00:25:20 +0000
Message-ID: <316542.patch.22a355477917@nixpkgs.nixlore.dev>
In-Reply-To: <316542@nixpkgs.nixlore.dev>
References: <316542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316542/commits/22a355477917867c37c889464dd9d6f289904772
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/pydantic-extra-types/blob/refs/tags/v2.7.0/HISTORY.md
---
 .../python-modules/pydantic-extra-types/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-extra-types/default.nix b/pkgs/development/python-modules/pydantic-extra-types/default.nix
index 0a9970552c81..4b6ec334d1cd 100644
--- a/pkgs/development/python-modules/pydantic-extra-types/default.nix
+++ b/pkgs/development/python-modules/pydantic-extra-types/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pydantic-extra-types";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-extra-types";
     rev = "refs/tags/v${version}";
-    hash = "sha256-XLVhoZ3+TfVYEuk/5fORaGpCBaB5NcuskWhHgt+llS0=";
+    hash = "sha256-g4ZRUcc8pDVfwCQKWTGwmNJwfGY85cROR6yT+ppmPZo=";
   };
 
   nativeBuildInputs = [ hatchling ];
