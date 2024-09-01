From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/49] python312Packages.py-synologydsm-api: 2.4.5 -> 2.5.2
Date: Sun, 01 Sep 2024 02:37:13 +0000
Message-ID: <338722.patch.2319f6d3c2d7@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/2319f6d3c2d76efd882387673c908ed2971c0390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mib1185/py-synologydsm-api/compare/refs/tags/v2.4.5...v2.5.2

Changelog: https://github.com/mib1185/py-synologydsm-api/releases/tag/v2.5.0
           https://github.com/mib1185/py-synologydsm-api/releases/tag/v2.5.1
           https://github.com/mib1185/py-synologydsm-api/releases/tag/v2.5.2
---
 .../python-modules/py-synologydsm-api/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/py-synologydsm-api/default.nix b/pkgs/development/python-modules/py-synologydsm-api/default.nix
index 93a5f245ff1b..7fe3f1f61f4d 100644
--- a/pkgs/development/python-modules/py-synologydsm-api/default.nix
+++ b/pkgs/development/python-modules/py-synologydsm-api/default.nix
@@ -11,16 +11,16 @@
 
 buildPythonPackage rec {
   pname = "py-synologydsm-api";
-  version = "2.4.5";
-  format = "pyproject";
+  version = "2.5.2";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "mib1185";
     repo = "py-synologydsm-api";
     rev = "refs/tags/v${version}";
-    hash = "sha256-aVU+E5TwGIH+y7qtS5pBkW14EbZI6kb1Hy2zEqk1nrk=";
+    hash = "sha256-c1qNCOmGEiI+bHDGxJ7OtdmPFcdkev+5U9cuDC8O5iQ=";
   };
 
   build-system = [ setuptools ];
