From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.types-python-dateutil: 2.9.0.20240316 -> 2.9.0.20240821
Date: Fri, 23 Aug 2024 07:05:53 +0000
Message-ID: <336710.patch.951da0d42d06@nixpkgs.nixlore.dev>
In-Reply-To: <336710@nixpkgs.nixlore.dev>
References: <336710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336710/commits/951da0d42d0608e4af589b312cc80af3597b6c3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-python-dateutil/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-python-dateutil/default.nix b/pkgs/development/python-modules/types-python-dateutil/default.nix
index a84b7e22b810..e4739be8ac1a 100644
--- a/pkgs/development/python-modules/types-python-dateutil/default.nix
+++ b/pkgs/development/python-modules/types-python-dateutil/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "types-python-dateutil";
-  version = "2.9.0.20240316";
+  version = "2.9.0.20240821";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XS8uJAuGkF5AlE3Xh9ttqSY/Deq+8Qdt2u15c1HsAgI=";
+    hash = "sha256-lknR3Lb+8QRvsYvr6eoqoAKLFgkYUYw0WJpGBF9uvZg=";
   };
 
   nativeBuildInputs = [ setuptools ];
