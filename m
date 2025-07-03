From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/45] python313Packages.pyairnow: 1.2.2 -> 1.3.1
Date: Thu, 03 Jul 2025 17:46:11 +0000
Message-ID: <422162.patch.b62163f7b241@nixpkgs.nixlore.dev>
In-Reply-To: <422162@nixpkgs.nixlore.dev>
References: <422162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422162/commits/b62163f7b24184dbba52749fd562acd6eb4e2ac0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asymworks/pyairnow/compare/refs/tags/v1.2.2...refs/tags/v1.3.1

Changelog: https://github.com/asymworks/pyairnow/blob/v1.3.1/CHANGELOG.md
---
 pkgs/development/python-modules/pyairnow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyairnow/default.nix b/pkgs/development/python-modules/pyairnow/default.nix
index eef69a9c2fae..ade0b4f20f1e 100644
--- a/pkgs/development/python-modules/pyairnow/default.nix
+++ b/pkgs/development/python-modules/pyairnow/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pyairnow";
-  version = "1.2.2";
+  version = "1.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "asymworks";
     repo = "pyairnow";
     tag = "v${version}";
-    hash = "sha256-KjOu9V92n2rq8iOkgutlK7EMRvirFAEK8oxseI+dr2s=";
+    hash = "sha256-BGTtDMq5SnYrk1qT6OkGa1tkxYH5umbMC5Udmffyf+g=";
   };
 
   build-system = [ poetry-core ];
