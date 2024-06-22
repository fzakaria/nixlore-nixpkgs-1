From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.uiprotect: 1.7.2 -> 1.20.0
Date: Sat, 22 Jun 2024 11:02:53 +0000
Message-ID: <321733.patch.421a84f0f93a@nixpkgs.nixlore.dev>
In-Reply-To: <321733@nixpkgs.nixlore.dev>
References: <321733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321733/commits/421a84f0f93a330a24250a36be0306a35ed6d226
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uilibs/uiprotect/compare/refs/tags/v1.7.2...v1.20.0

Changelog: https://github.com/uilibs/uiprotect/blob/refs/tags/v1.20.0/CHANGELOG.md
---
 pkgs/development/python-modules/uiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 77a4f48428d2..ffd30ec1db0c 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "uiprotect";
-  version = "1.7.2";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     rev = "refs/tags/v${version}";
-    hash = "sha256-gr+P7V0vsmWha/Di3BGORjssCLz0lsufawzMZKOMYt0=";
+    hash = "sha256-zaZdWpA9v/xiehBJpe40wdmyrspQ5w6vXdxUyd5PRms=";
   };
 
   postPatch = ''
