From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tencentcloud-sdk-python: 3.0.1325 -> 3.0.1326
Date: Wed, 26 Feb 2025 18:45:32 +0000
Message-ID: <385347.patch.b2af0409350b@nixpkgs.nixlore.dev>
In-Reply-To: <385347@nixpkgs.nixlore.dev>
References: <385347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385347/commits/b2af0409350bf8cf0f2df45bdd17941906f21dea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1325...3.0.1326

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1326/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 0d0e81d4f896..12e948a392c4 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1325";
+  version = "3.0.1326";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-r4mq+ULtwh3k74h4J/e9uZi/Y5kaIlUZ2D5Zh5kxSbk=";
+    hash = "sha256-DbFPKt4QVe89VDkQy/d/MAXOdeg2mc5/91EAuru1AEA=";
   };
 
   build-system = [ setuptools ];
