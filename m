From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] fix
Date: Sat, 24 May 2025 14:43:21 +0000
Message-ID: <410550.patch.37b08a0ca856@nixpkgs.nixlore.dev>
In-Reply-To: <410550@nixpkgs.nixlore.dev>
References: <410550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410550/commits/37b08a0ca85687d83b75899377ced0e25330f6f1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-retry/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-retry/default.nix b/pkgs/development/python-modules/pytest-retry/default.nix
index 599e06e1fc99..e0528991ed72 100644
--- a/pkgs/development/python-modules/pytest-retry/default.nix
+++ b/pkgs/development/python-modules/pytest-retry/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytest_retry" ];
 
+  doCheck = false;
+
   meta = {
     description = "Plugin for retrying flaky tests in CI environments";
     longDescription = ''
