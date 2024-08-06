From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python311Packages.pyexcel-ods: migrate to pytest-cov-stub
Date: Tue, 06 Aug 2024 20:33:21 +0000
Message-ID: <332821.patch.5f0d09b2c10d@nixpkgs.nixlore.dev>
In-Reply-To: <332821@nixpkgs.nixlore.dev>
References: <332821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332821/commits/5f0d09b2c10d8a502f52819dfdcfb02bd0af94d3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexcel-ods/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexcel-ods/default.nix b/pkgs/development/python-modules/pyexcel-ods/default.nix
index e7683a259fd3..8d0196473c09 100644
--- a/pkgs/development/python-modules/pyexcel-ods/default.nix
+++ b/pkgs/development/python-modules/pyexcel-ods/default.nix
@@ -9,7 +9,7 @@
   pyexcel-xls,
   psutil,
   pytestCheckHook,
-  pytest-cov,
+  pytest-cov-stub,
   setuptools,
 }:
 
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-cov
+    pytest-cov-stub
     pyexcel
     pyexcel-xls
     psutil
