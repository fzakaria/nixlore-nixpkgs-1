From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pandantic: 1.0.0 -> 1.0.1
Date: Mon, 21 Apr 2025 13:13:40 +0000
Message-ID: <400529.patch.4b9678b527f9@nixpkgs.nixlore.dev>
In-Reply-To: <400529@nixpkgs.nixlore.dev>
References: <400529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400529/commits/4b9678b527f944cac7af651c53cf826be233ce70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandantic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pandantic/default.nix b/pkgs/development/python-modules/pandantic/default.nix
index bd97970dce9b..a8ba96fe5914 100644
--- a/pkgs/development/python-modules/pandantic/default.nix
+++ b/pkgs/development/python-modules/pandantic/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pandantic";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "wesselhuising";
     repo = "pandantic";
     tag = version;
-    hash = "sha256-c108zoKBnjlELCDia8XSsdG8Exa/k7HKyRvcTocndss=";
+    hash = "sha256-lqd4aQiBMbATFMdftKQeTlqQ3MGrxm2shb7qil+84iA=";
   };
 
   build-system = [ poetry-core ];
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   meta = {
     description = "Module to enriche the Pydantic BaseModel class";
     homepage = "https://github.com/wesselhuising/pandantic";
-    changelog = "https://github.com/wesselhuising/pandantic/releases/tag/${version}";
+    changelog = "https://github.com/wesselhuising/pandantic/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
