From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.license-expression: refactor
Date: Tue, 13 Aug 2024 17:05:15 +0000
Message-ID: <334436.patch.04bae32729e8@nixpkgs.nixlore.dev>
In-Reply-To: <334436@nixpkgs.nixlore.dev>
References: <334436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334436/commits/04bae32729e8fbf5c3e697d4650775aca05349a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/license-expression/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/license-expression/default.nix b/pkgs/development/python-modules/license-expression/default.nix
index 67170c5965fd..7e2233034389 100644
--- a/pkgs/development/python-modules/license-expression/default.nix
+++ b/pkgs/development/python-modules/license-expression/default.nix
@@ -24,9 +24,9 @@ buildPythonPackage rec {
 
   dontConfigure = true;
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ boolean-py ];
+  dependencies = [ boolean-py ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
