From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.dash-bootstrap-components: 2.0.1 -> 2.0.2
Date: Fri, 18 Apr 2025 09:47:05 +0000
Message-ID: <399698.patch.ded2d4120e40@nixpkgs.nixlore.dev>
In-Reply-To: <399698@nixpkgs.nixlore.dev>
References: <399698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399698/commits/ded2d4120e40e92b5ac61bbaef1ded813a77d59a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/facultyai/dash-bootstrap-components/releases/tag/2.0.2
---
 .../python-modules/dash-bootstrap-components/default.nix   | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
index 9dc33d119b02..e74224bc346a 100644
--- a/pkgs/development/python-modules/dash-bootstrap-components/default.nix
+++ b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
@@ -4,20 +4,17 @@
   fetchPypi,
   dash,
   hatchling,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "dash-bootstrap-components";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     inherit version;
     pname = "dash_bootstrap_components";
-    hash = "sha256-PMZYbzfLP8wEvHLTgBwHt5IEAGaizHjSMwiFUpJl7Cg=";
+    hash = "sha256-81IY8OXisVkSHz4BDmGzImsKZ4svWC0L0gfULSkTLMA=";
   };
 
   build-system = [ hatchling ];
