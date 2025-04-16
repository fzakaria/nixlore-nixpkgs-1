From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.textual-serve: 1.1.1 -> 1.1.2
Date: Wed, 16 Apr 2025 22:48:30 +0000
Message-ID: <399331.patch.9a7d5fc23141@nixpkgs.nixlore.dev>
In-Reply-To: <399331@nixpkgs.nixlore.dev>
References: <399331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399331/commits/9a7d5fc23141637ab89d381e764c4f96b7dfb157
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual-serve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-serve/default.nix b/pkgs/development/python-modules/textual-serve/default.nix
index 8a50b830ed0b..947bb63bdb26 100644
--- a/pkgs/development/python-modules/textual-serve/default.nix
+++ b/pkgs/development/python-modules/textual-serve/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "textual-serve";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   # No tags on GitHub
   src = fetchPypi {
     pname = "textual_serve";
     inherit version;
-    hash = "sha256-ccZiRyxGLl42je/GYO5ujq47/aiMpAwFDFVHRobrDFQ=";
+    hash = "sha256-DMr5ud+cCNSy16CIfK0yciQ7qH9oGSw2T0vtW2g+S9Q=";
   };
 
   build-system = [
