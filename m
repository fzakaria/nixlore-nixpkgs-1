From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tencentcloud-sdk-python: 3.0.1321 -> 3.0.1322
Date: Sat, 22 Feb 2025 01:16:55 +0000
Message-ID: <384095.patch.185e1cd1cf34@nixpkgs.nixlore.dev>
In-Reply-To: <384095@nixpkgs.nixlore.dev>
References: <384095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384095/commits/185e1cd1cf34fe0f770a0afd8e7e5e2a3f6efd15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1321...3.0.1322

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1322/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 7a316c5d7e59..e10559fdcb59 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1321";
+  version = "3.0.1322";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-KE+tZtikP1WU/WS1nGd/b69/GOKaKG7ToVJ72LD7XVc=";
+    hash = "sha256-HBfY0d4FODjd6QtnQbiZCkZJBuv9mWWVRuXVPHEkckA=";
   };
 
   build-system = [ setuptools ];
