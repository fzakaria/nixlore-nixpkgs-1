From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.types-pytz: 2026.6.0.20261122 -> 2026.6.0.20261206
Date: Fri, 11 Dec 2026 15:52:06 +0000
Message-ID: <600860.patch.8b1a33d5b896@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/8b1a33d5b896adaa7c1f1fec50e92ec1e3801695
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-pytz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-pytz/default.nix b/pkgs/development/python-modules/types-pytz/default.nix
index 4ac211298559..c48ba6a3d3a4 100644
--- a/pkgs/development/python-modules/types-pytz/default.nix
+++ b/pkgs/development/python-modules/types-pytz/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-pytz";
-  version = "2026.6.0.20261122";
+  version = "2026.6.0.20261206";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_pytz";
     inherit (finalAttrs) version;
-    hash = "sha256-hj6Ajbq85gUHM6iTFdUG98xOyi8eld1Poqg8P5QWqkw=";
+    hash = "sha256-D0MVAchL/dg4FCRuDkmcYlRbIDK5Xlj9vGDCXI4G61k=";
   };
 
   build-system = [ setuptools ];
