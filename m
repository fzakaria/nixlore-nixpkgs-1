From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-datemath: 3.0.1 -> 3.0.3
Date: Fri, 13 Sep 2024 19:58:05 +0000
Message-ID: <341652.patch.af9d039fe487@nixpkgs.nixlore.dev>
In-Reply-To: <341652@nixpkgs.nixlore.dev>
References: <341652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341652/commits/af9d039fe4871bcf639a6ce212463c620d2c4b44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-datemath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-datemath/default.nix b/pkgs/development/python-modules/python-datemath/default.nix
index 44b05d8fa72d..f5c1306f6631 100644
--- a/pkgs/development/python-modules/python-datemath/default.nix
+++ b/pkgs/development/python-modules/python-datemath/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "python-datemath";
-  version = "3.0.1";
+  version = "3.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "nickmaccarthy";
     repo = "python-datemath";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BL+F2oHM49QiwV1/rjXz3wLp+EaTfmc5tAdlsGKq8ag=";
+    hash = "sha256-VwdY6Gmbmoy7EKZjUlWj56uSiE0OdegPiQv+rmigkq8=";
   };
 
   build-system = [ setuptools ];
