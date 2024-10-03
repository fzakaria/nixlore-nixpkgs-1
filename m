From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/34] python312Packages.python-kasa: 0.7.3 -> 0.7.4
Date: Thu, 03 Oct 2024 02:49:31 +0000
Message-ID: <346048.patch.250f63e097ed@nixpkgs.nixlore.dev>
In-Reply-To: <346048@nixpkgs.nixlore.dev>
References: <346048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346048/commits/250f63e097ed8db054a6252a20dd6b6ceb13881a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-kasa/python-kasa/compare/refs/tags/0.7.3...0.7.4

Changelog: https://github.com/python-kasa/python-kasa/blob/0.7.4/CHANGELOG.md
---
 pkgs/development/python-modules/python-kasa/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index dcb2a96f671a..9561deec1b07 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -14,6 +14,7 @@
   pytest-asyncio,
   pytest-freezer,
   pytest-mock,
+  pytest-socket,
   pytestCheckHook,
   pythonOlder,
   rich,
@@ -22,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "python-kasa";
-  version = "0.7.3";
+  version = "0.7.4";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -31,7 +32,7 @@ buildPythonPackage rec {
     owner = "python-kasa";
     repo = "python-kasa";
     rev = "refs/tags/${version}";
-    hash = "sha256-41FY1KaPDQxOHtxgaKRakNbiBm/qPYCICpvzxVAmSD8=";
+    hash = "sha256-dzDbA/iJUfTQNKq2V1PlCYpIeg031Fm0JyZvHrDWqHI=";
   };
 
   build-system = [ hatchling ];
@@ -48,6 +49,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-freezer
     pytest-mock
+    pytest-socket
     pytestCheckHook
     voluptuous
   ];
