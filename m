From: "Jessica Kay" <jesskay@psquid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.brother-ql: 0.11.1 -> 0.11.2
Date: Thu, 18 Jul 2024 22:16:14 +0000
Message-ID: <328273.patch.a2ca50859256@nixpkgs.nixlore.dev>
In-Reply-To: <328273@nixpkgs.nixlore.dev>
References: <328273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328273/commits/a2ca508592569366c94531bbd850b36a113228f6
X-GitHub-Login: jesskay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brother-ql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
index 045ca469daf2..77988d86fa44 100644
--- a/pkgs/development/python-modules/brother-ql/default.nix
+++ b/pkgs/development/python-modules/brother-ql/default.nix
@@ -16,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "brother-ql";
-  version = "0.11.1";
+  version = "0.11.2";
   format = "pyproject";
 
   src = fetchPypi {
     pname = "brother_ql_next";
     inherit version;
-    hash = "sha256-jG8OvzDy2+2OpdVVixNguLsSwRbSIyvVEbVvorcgxfU=";
+    hash = "sha256-3rTf+4W5KK7zSGIE3bBHXHE0hjyvpjB0IiEtbax6mkU=";
   };
 
   propagatedBuildInputs = [
