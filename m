From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tencentcloud-sdk-python: 3.0.1188 -> 3.0.1189
Date: Tue, 16 Jul 2024 09:30:54 +0000
Message-ID: <327605.patch.62e989b0a921@nixpkgs.nixlore.dev>
In-Reply-To: <327605@nixpkgs.nixlore.dev>
References: <327605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327605/commits/62e989b0a921feacb29946f4c6e2c6358464cd17
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1188...3.0.1189

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1189/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 3cbf190a22ec..363eddabda7b 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1188";
+  version = "3.0.1189";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-crpn9OLOqS1EAFaz1ZUNpc7CYyxDG3aA6/tubHHZm9g=";
+    hash = "sha256-JLXNpARxKar33q+AX9F2RUF3bDZKlaodCzqyf/diC9g=";
   };
 
   build-system = [ setuptools ];
