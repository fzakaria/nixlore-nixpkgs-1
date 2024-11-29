From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.multipart: 1.1.0 -> 1.2.1
Date: Fri, 29 Nov 2024 18:59:15 +0000
Message-ID: <360195.patch.c5310090f8e8@nixpkgs.nixlore.dev>
In-Reply-To: <360195@nixpkgs.nixlore.dev>
References: <360195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360195/commits/c5310090f8e8d28f3927a5e4dc83f320a2482f0a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/defnull/multipart/compare/refs/tags/v1.1.0...v1.2.1

Changelog: https://github.com/defnull/multipart/blob/refs/tags/v1.2.1/CHANGELOG.rst
---
 pkgs/development/python-modules/multipart/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/multipart/default.nix b/pkgs/development/python-modules/multipart/default.nix
index 46ccd9bfa8f3..ff4aa63698db 100644
--- a/pkgs/development/python-modules/multipart/default.nix
+++ b/pkgs/development/python-modules/multipart/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "multipart";
-  version = "1.1.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "defnull";
     repo = "multipart";
     rev = "refs/tags/v${version}";
-    hash = "sha256-RaHAV1LapYf0zRW7cxxbe7ysAJ5xB6EvF1bsCbCWS0U=";
+    hash = "sha256-mQMv5atWrWpwyY9YYjaRYNDm5AfW54drPSKL7qiae+I=";
   };
 
   build-system = [ flit-core ];
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "multipart" ];
 
   meta = {
-    changelog = "https://github.com/defnull/multipart/blob/${src.rev}/README.rst#changelog";
+    changelog = "https://github.com/defnull/multipart/blob/${src.rev}/CHANGELOG.rst";
     description = "Parser for multipart/form-data";
     homepage = "https://github.com/defnull/multipart";
     license = lib.licenses.mit;
