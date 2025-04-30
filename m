From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] python312Packages.python-mistralclient: 5.3.0 -> 5.4.0
Date: Wed, 30 Apr 2025 22:40:07 +0000
Message-ID: <403165.patch.b487e1250926@nixpkgs.nixlore.dev>
In-Reply-To: <403165@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165/commits/b487e125092675bc1e229b014ba0232cc455ad57
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/python-mistralclient/compare/5.3.0...5.4.0
---
 .../python-modules/python-mistralclient/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-mistralclient/default.nix b/pkgs/development/python-modules/python-mistralclient/default.nix
index dc763e1c54bc..e4af29877349 100644
--- a/pkgs/development/python-modules/python-mistralclient/default.nix
+++ b/pkgs/development/python-modules/python-mistralclient/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "python-mistralclient";
-  version = "5.3.0";
+  version = "5.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     owner = "openstack";
     repo = "python-mistralclient";
     rev = version;
-    hash = "sha256-Vi56+OlFU2Aj7yJ/cH5y0ZbzPhglTciJcTnkbA0S7Qo=";
+    hash = "sha256-c1kMDyRNMZKnDvL993WvZSsjkXgYLM2+9KBmF+I4vnM=";
   };
 
   env.PBR_VERSION = version;
