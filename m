From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pycfmodel: 1.0.0 -> 1.0.1
Date: Tue, 04 Mar 2025 10:28:28 +0000
Message-ID: <386979.patch.0aa3b417d2d8@nixpkgs.nixlore.dev>
In-Reply-To: <386979@nixpkgs.nixlore.dev>
References: <386979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386979/commits/0aa3b417d2d888a9d0e9b70ee78e2f92e00aa90e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: Skyscanner/pycfmodel@refs/tags/v1.0.0...v1.0.1

Changelog: https://github.com/Skyscanner/pycfmodel/releases/tag/v1.0.1
---
 pkgs/development/python-modules/pycfmodel/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pycfmodel/default.nix b/pkgs/development/python-modules/pycfmodel/default.nix
index 4abf2d44196e..4b024bf1b7fa 100644
--- a/pkgs/development/python-modules/pycfmodel/default.nix
+++ b/pkgs/development/python-modules/pycfmodel/default.nix
@@ -11,16 +11,16 @@
 
 buildPythonPackage rec {
   pname = "pycfmodel";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "Skyscanner";
     repo = "pycfmodel";
-    tag = version;
-    hash = "sha256-iCjOSwW6rdG3H4e/B/um+QioP45nOr9OcPAwXxZs3mU=";
+    tag = "v${version}";
+    hash = "sha256-TcSTJevWcr+fnQrYBkygPrMKhHb9QYAlmTkC6hlM2BE=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
