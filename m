From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.dnfile: 0.14.1 -> 0.15.0
Date: Mon, 25 Mar 2024 08:28:49 +0000
Message-ID: <298873.patch.fc029c2e53e8@nixpkgs.nixlore.dev>
In-Reply-To: <298873@nixpkgs.nixlore.dev>
References: <298873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298873/commits/fc029c2e53e8cd281ccf59d7e2ab6888c49f0a18
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/malwarefrank/dnfile/compare/refs/tags/v0.14.1...v0.15.0

Changelog: https://github.com/malwarefrank/dnfile/blob/v0.15.0/HISTORY.rst
---
 pkgs/development/python-modules/dnfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dnfile/default.nix b/pkgs/development/python-modules/dnfile/default.nix
index 232927aace70..71f7e33a877e 100644
--- a/pkgs/development/python-modules/dnfile/default.nix
+++ b/pkgs/development/python-modules/dnfile/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "dnfile";
-  version = "0.14.1";
+  version = "0.15.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "malwarefrank";
     repo = "dnfile";
     rev = "refs/tags/v${version}";
-    hash = "sha256-5xkoG7c9Piwrv+9qour7MZ+rabdngtd05b0T+AU8tSo=";
+    hash = "sha256-HzlMJ4utBHyLLhO+u0uiTfqtk8jX80pEyO75QvpJ3yg=";
     fetchSubmodules = true;
   };
 
