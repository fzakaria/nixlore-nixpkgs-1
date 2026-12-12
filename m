From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vulners: 4.5.0 -> 4.6.1
Date: Sat, 12 Dec 2026 10:59:09 +0000
Message-ID: <601245.patch.5867d3945647@nixpkgs.nixlore.dev>
In-Reply-To: <601245@nixpkgs.nixlore.dev>
References: <601245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601245/commits/5867d3945647f08b0632bc780b197b55bc55c49f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vulnersCom/api/blob/refs/tags/v4.6.1/CHANGELOG.md
---
 pkgs/development/python-modules/vulners/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/vulners/default.nix b/pkgs/development/python-modules/vulners/default.nix
index 45ea0d4c520b..96f98fb0aef7 100644
--- a/pkgs/development/python-modules/vulners/default.nix
+++ b/pkgs/development/python-modules/vulners/default.nix
@@ -8,9 +8,9 @@
   httpx,
   ijson,
   isal,
+  meteorjson,
   nix-update-script,
   opentelemetry-api,
-  orjson,
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vulners";
-  version = "4.5.0";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vulnersCom";
     repo = "api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QA7kcSytvcifF2Tyor4BfcAPGqizP4Fq0s9XDhzYr8k=";
+    hash = "sha256-4Ntv7mTAR2AGyXYDTrwXQfLkLGOrEtshWR+CppI2acg=";
   };
 
   postPatch = ''
@@ -53,7 +53,7 @@ buildPythonPackage (finalAttrs: {
     httpx
     ijson
     isal
-    orjson
+    meteorjson
     pydantic
     stream-unzip
     typing-extensions
