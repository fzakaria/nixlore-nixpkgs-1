From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tencentcloud-sdk-python: 3.0.1216 -> 3.0.1218
Date: Tue, 27 Aug 2024 08:30:23 +0000
Message-ID: <337658.patch.25ad5d0fba00@nixpkgs.nixlore.dev>
In-Reply-To: <337658@nixpkgs.nixlore.dev>
References: <337658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337658/commits/25ad5d0fba00dcc42d992b56ec089ab68df79d4d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1216...3.0.1218

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1218/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index f3a7d02a1652..df8ac9f40780 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1216";
+  version = "3.0.1218";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-2/qt5Ttyvl2O1ekiICWUkKJa4Bzaqnz+8P1VrDKc4+w=";
+    hash = "sha256-ciG2UCF+k+EFKvjxak6t9Wu9C273O3IJeoyjiqnqHuk=";
   };
 
   build-system = [ setuptools ];
