From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python311Packages.osprofiler: 4.1.0 -> 4.2.0
Date: Thu, 12 Sep 2024 18:32:24 +0000
Message-ID: <341431.patch.aba2d9e6ee6e@nixpkgs.nixlore.dev>
In-Reply-To: <341431@nixpkgs.nixlore.dev>
References: <341431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341431/commits/aba2d9e6ee6e9407f70243004ae931f95e01ddd6
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/osprofiler/compare/4.1.0...4.2.0
---
 pkgs/development/python-modules/osprofiler/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osprofiler/default.nix b/pkgs/development/python-modules/osprofiler/default.nix
index 546d7e5fedf6..efcf777fd8a0 100644
--- a/pkgs/development/python-modules/osprofiler/default.nix
+++ b/pkgs/development/python-modules/osprofiler/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   netaddr,
   oslo-concurrency,
+  oslo-config,
   oslo-serialization,
   oslo-utils,
   prettytable,
@@ -14,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "osprofiler";
-  version = "4.1.0";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-V4N7YgWBsTREouIFZHddT8c+/2fHiIr5mUftWC/lFLA=";
+    hash = "sha256-bdHEviZFqPJBIQVdpbtGFojcr8fmtNS6vA7xumaQJ4E=";
   };
 
   build-system = [ setuptools ];
@@ -27,6 +28,7 @@ buildPythonPackage rec {
   dependencies = [
     netaddr
     oslo-concurrency
+    oslo-config
     oslo-serialization
     oslo-utils
     prettytable
