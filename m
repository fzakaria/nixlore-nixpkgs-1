From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.ldap3-bleeding-edge: 2.10.1.1337 -> 2.10.1.1338
Date: Fri, 14 Mar 2025 19:35:49 +0000
Message-ID: <389915.patch.b7459dbda56a@nixpkgs.nixlore.dev>
In-Reply-To: <389915@nixpkgs.nixlore.dev>
References: <389915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389915/commits/b7459dbda56a36313e7ac53ac98be60ac58e23cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ldap3-bleeding-edge/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix b/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix
index 23733a9be2fa..82abd2041a05 100644
--- a/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix
+++ b/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "ldap3-bleeding-edge";
-  version = "2.10.1.1337";
+  version = "2.10.1.1338";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ldap3_bleeding_edge";
     inherit version;
-    hash = "sha256-j4hzcqwOONol6YqY9Ldz9YphjPmacFoVyqUnMHW1aZk=";
+    hash = "sha256-7j5W1C0scvjm6j3eueNomdTRd+Uzishhr2U1bb1gB3s=";
   };
 
   build-system = [ setuptools ];
