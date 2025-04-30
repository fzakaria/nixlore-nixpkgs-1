From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python312Packages.python-designateclient: 6.1.0 -> 6.2.0
Date: Wed, 30 Apr 2025 22:40:06 +0000
Message-ID: <403165.patch.9818d246d1a3@nixpkgs.nixlore.dev>
In-Reply-To: <403165@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165/commits/9818d246d1a36941b25e8553edde8ff43257eaf2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-designateclient/compare/6.1.0...6.2.0
---
 .../python-modules/python-designateclient/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-designateclient/default.nix b/pkgs/development/python-modules/python-designateclient/default.nix
index dd638353d372..632b79265d5c 100644
--- a/pkgs/development/python-modules/python-designateclient/default.nix
+++ b/pkgs/development/python-modules/python-designateclient/default.nix
@@ -22,17 +22,17 @@
 
 buildPythonPackage rec {
   pname = "python-designateclient";
-  version = "6.1.0";
+  version = "6.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitea {
     domain = "opendev.org";
     owner = "openstack";
     repo = "python-designateclient";
     rev = version;
-    hash = "sha256-MwcpRQXH8EjWv41iHxorbFL9EpYu8qOLkDeUx6inEAU=";
+    hash = "sha256-Upfu6FDaCRXniJLacuIt6K0qi8aOvHU0t43F3uWvhG8=";
   };
 
   env.PBR_VERSION = version;
