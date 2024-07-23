From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.types-setuptools: 70.0.0.20240524 -> 71.1.0.20240723
Date: Tue, 23 Jul 2024 20:38:25 +0000
Message-ID: <329502.patch.5bb60ebfe1ec@nixpkgs.nixlore.dev>
In-Reply-To: <329502@nixpkgs.nixlore.dev>
References: <329502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329502/commits/5bb60ebfe1ecbb88737e138103e95a7fcc2cc778
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-setuptools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-setuptools/default.nix b/pkgs/development/python-modules/types-setuptools/default.nix
index 0c5bcbbb5c48..ed6e1cf479cb 100644
--- a/pkgs/development/python-modules/types-setuptools/default.nix
+++ b/pkgs/development/python-modules/types-setuptools/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "types-setuptools";
-  version = "70.0.0.20240524";
+  version = "71.1.0.20240723";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4x/ue50V71OYBSZXmsYImzrlGgBaKBrPlxeOkKxxr/Y=";
+    hash = "sha256-ipNJA4x+ItiObF2cZwWzR7IpMEJBFKRSwXEomehRMf8=";
   };
 
   nativeBuildInputs = [ setuptools ];
