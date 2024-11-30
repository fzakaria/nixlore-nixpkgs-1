From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.pyqodeng-angr: 0.0.11 -> 0.0.13
Date: Sat, 30 Nov 2024 05:46:09 +0000
Message-ID: <360310.patch.f0f8b0d5615a@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310/commits/f0f8b0d5615a67044201c5746a108721eb7bc81a
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/pyqodeng/compare/refs/tags/v0.0.11...v0.0.13

Changelog: https://github.com/angr/pyqodeng/blob/refs/tags/v0.0.13/CHANGELOG.rst
---
 pkgs/development/python-modules/pyqodeng-angr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqodeng-angr/default.nix b/pkgs/development/python-modules/pyqodeng-angr/default.nix
index d0a57da32491..2724a0c95814 100644
--- a/pkgs/development/python-modules/pyqodeng-angr/default.nix
+++ b/pkgs/development/python-modules/pyqodeng-angr/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pyqodeng-angr";
-  version = "0.0.11";
+  version = "0.0.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "pyqodeng";
     tag = "v${version}";
-    hash = "sha256-QA/h5CHGrv3HYIrRaJ1Eq+iXXmQ6dYbq2zixeO9rS1c=";
+    hash = "sha256-t4LcPVQfktAaTqTr9L2VDCEHbSO7qxCvUDz6rj0Zre4=";
   };
 
   postPatch = ''
