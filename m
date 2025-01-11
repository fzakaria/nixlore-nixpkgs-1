From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.freebox-api: 1.2.1 -> 1.2.2
Date: Sat, 11 Jan 2025 09:19:19 +0000
Message-ID: <372876.patch.1435695ddb24@nixpkgs.nixlore.dev>
In-Reply-To: <372876@nixpkgs.nixlore.dev>
References: <372876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372876/commits/1435695ddb24e21e4e93505e896c3bca63285f2c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/freebox-api/compare/refs/tags/v1.2.1...v1.2.2

Changelog: https://github.com/hacf-fr/freebox-api/releases/tag/v1.2.2
---
 pkgs/development/python-modules/freebox-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/freebox-api/default.nix b/pkgs/development/python-modules/freebox-api/default.nix
index 9aeb01139bed..d1c609059191 100644
--- a/pkgs/development/python-modules/freebox-api/default.nix
+++ b/pkgs/development/python-modules/freebox-api/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "freebox-api";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "hacf-fr";
     repo = "freebox-api";
     tag = "v${version}";
-    hash = "sha256-a4d7fjSPBcVlCkY8y7dTLPW949YUg9wD62kQxJRxp0I=";
+    hash = "sha256-piPC3F63Yqk1rYPYyIoEHSpC8TS4HyIVa8XbQlAgcqA=";
   };
 
   build-system = [
