From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.aionotion: 2024.02.2 -> 2024.03.0
Date: Fri, 08 Mar 2024 12:34:33 +0000
Message-ID: <294268.patch.4c3ed8aeba69@nixpkgs.nixlore.dev>
In-Reply-To: <294268@nixpkgs.nixlore.dev>
References: <294268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294268/commits/4c3ed8aeba691c8491f6a25f51d484b0d769effe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bachya/aionotion/compare/refs/tags/2024.02.2...2024.03.0

Changelog: https://github.com/bachya/aionotion/releases/tag/refs/tags/2024.03.0
---
 pkgs/development/python-modules/aionotion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aionotion/default.nix b/pkgs/development/python-modules/aionotion/default.nix
index ce0bf222341d..9fe37c993f4b 100644
--- a/pkgs/development/python-modules/aionotion/default.nix
+++ b/pkgs/development/python-modules/aionotion/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "aionotion";
-  version = "2024.02.2";
+  version = "2024.03.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "bachya";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-xehHOB4iUMT1kKEK4jQzaj7hH9fmiY7mZxGC3CLnpAs=";
+    hash = "sha256-BsbfLb5wCVxR8v2U2Zzt7LMl7XJcZWfVjZN47VDkhFc=";
   };
 
   nativeBuildInputs = [
