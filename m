From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.deprecated: 1.2.14 -> 1.2.15
Date: Wed, 08 Jan 2025 08:35:50 +0000
Message-ID: <372065.patch.01f65df67305@nixpkgs.nixlore.dev>
In-Reply-To: <372065@nixpkgs.nixlore.dev>
References: <372065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372065/commits/01f65df67305d0f08fb5b3386bfa919902d94d7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tantale/deprecated/compare/refs/tags/v1.2.14...v1.2.15
---
 pkgs/development/python-modules/deprecated/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
index 173d0a25a5e7..f3caa9cefcd4 100644
--- a/pkgs/development/python-modules/deprecated/default.nix
+++ b/pkgs/development/python-modules/deprecated/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "deprecated";
-  version = "1.2.14";
+  version = "1.2.15";
   pyproject = true;
 
   outputs = [
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "tantale";
     repo = "deprecated";
     tag = "v${version}";
-    hash = "sha256-H5Gp2F/ChMeEH4fSYXIB34syDIzDymfN949ksJnS0k4=";
+    hash = "sha256-slMPL2L0TZ7L19nfHMOM4jQlkJ7HIyyDPlfC9yhhd98=";
   };
 
   build-system = [ setuptools ];
