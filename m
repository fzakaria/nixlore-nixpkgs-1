From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tencentcloud-sdk-python: 3.0.1253 -> 3.0.1254
Date: Wed, 23 Oct 2024 08:06:36 +0000
Message-ID: <350664.patch.75a18af20aa3@nixpkgs.nixlore.dev>
In-Reply-To: <350664@nixpkgs.nixlore.dev>
References: <350664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350664/commits/75a18af20aa3d7b804140c4468fbc395392335a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1253...3.0.1254

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1254/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 0631b8fc6da3..0a37723f120a 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1253";
+  version = "3.0.1254";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-UQeh2VTIIuTvvJ3+GfY0pfSFLyc2KCg0i5qlglhBAJY=";
+    hash = "sha256-W7HoyWUVN0peKFVeYpoOaPyMLezWEeasN3GcAxc9dUw=";
   };
 
   build-system = [ setuptools ];
