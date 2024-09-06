From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beanhub-import: 0.3.4 -> 1.0.1
Date: Fri, 06 Sep 2024 17:25:00 +0000
Message-ID: <340145.patch.2a02e10c7136@nixpkgs.nixlore.dev>
In-Reply-To: <340145@nixpkgs.nixlore.dev>
References: <340145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340145/commits/2a02e10c71361752ccd7ae3ea43e3f7d124063b6
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beanhub-import/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beanhub-import/default.nix b/pkgs/development/python-modules/beanhub-import/default.nix
index bfb3480bac99..420a7e020ea6 100644
--- a/pkgs/development/python-modules/beanhub-import/default.nix
+++ b/pkgs/development/python-modules/beanhub-import/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "beanhub-import";
-  version = "0.3.4";
+  version = "1.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "LaunchPlatform";
     repo = "beanhub-import";
     rev = "refs/tags/${version}";
-    hash = "sha256-igaW8vFUYagBfVQXL1Ulo7uhGilbOxxuyZV9Eda/Gto=";
+    hash = "sha256-jNwM+5On0BoCiqPfaWhHupXTQhinfobEkLbchP7OIHQ=";
   };
 
   build-system = [ poetry-core ];
