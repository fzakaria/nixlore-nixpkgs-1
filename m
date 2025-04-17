From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] h11: 0.14.0 -> 0.16.0
Date: Thu, 17 Apr 2025 06:21:42 +0000
Message-ID: <399393.patch.47426e53fd75@nixpkgs.nixlore.dev>
In-Reply-To: <399393@nixpkgs.nixlore.dev>
References: <399393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399393/commits/47426e53fd7594c4fb195e3143de99c16c5f7577
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-hyper/h11/compare/v0.14.0...v0.16.0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/h11/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/h11/default.nix b/pkgs/development/python-modules/h11/default.nix
index a7e4271006d7..0594cc3537a4 100644
--- a/pkgs/development/python-modules/h11/default.nix
+++ b/pkgs/development/python-modules/h11/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "h11";
-  version = "0.14.0";
+  version = "0.16.0";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jxn7vpnnJCD/NcALJ6NMuZN+kCqLgQ4siDAMbwo7aZ0=";
+    hash = "sha256-TjW5Vs9FeS5MqliF5p+6AL28b/r7+gIDAOVJsgjuX/E=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
