From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python312Packages.python-barbicanclient: 7.0.0 -> 7.1.0
Date: Wed, 30 Apr 2025 22:40:05 +0000
Message-ID: <403165.patch.7ff72c8d6cef@nixpkgs.nixlore.dev>
In-Reply-To: <403165@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165/commits/7ff72c8d6cef9a2c68f74dcd368a06f180563ddb
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-barbicanclient/compare/7.0.0...7.1.0
---
 .../python-modules/python-barbicanclient/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-barbicanclient/default.nix b/pkgs/development/python-modules/python-barbicanclient/default.nix
index 2b91fd28efc0..43a43e908de2 100644
--- a/pkgs/development/python-modules/python-barbicanclient/default.nix
+++ b/pkgs/development/python-modules/python-barbicanclient/default.nix
@@ -20,17 +20,17 @@
 
 buildPythonPackage rec {
   pname = "python-barbicanclient";
-  version = "7.0.0";
+  version = "7.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitea {
     domain = "opendev.org";
     owner = "openstack";
     repo = "python-barbicanclient";
     rev = version;
-    hash = "sha256-odoYyBulOQkjUpymFyZgvI+DYmdHJY3PaG8hh2ms+/0=";
+    hash = "sha256-VEK3MDuvciF4hpyNKTKWX2v3pSCcVi+YGgSKCLaWAuI=";
   };
 
   env.PBR_VERSION = version;
