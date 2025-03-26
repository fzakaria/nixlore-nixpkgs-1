From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygerber: 2.4.2 -> 2.4.3
Date: Wed, 26 Mar 2025 11:38:38 +0000
Message-ID: <393377.patch.623789b836b7@nixpkgs.nixlore.dev>
In-Reply-To: <393377@nixpkgs.nixlore.dev>
References: <393377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393377/commits/623789b836b735e32d8eb43296e5a8dcc579e648
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygerber/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygerber/default.nix b/pkgs/development/python-modules/pygerber/default.nix
index d0c0690bc5b4..79017768fd90 100644
--- a/pkgs/development/python-modules/pygerber/default.nix
+++ b/pkgs/development/python-modules/pygerber/default.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "pygerber";
-  version = "2.4.2";
+  version = "2.4.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     owner = "Argmaster";
     repo = "pygerber";
     tag = "v${version}";
-    hash = "sha256-N+9I59WiWXSXr7RrPzb7GFSqfjrd0q51AzalNFV4xEQ=";
+    hash = "sha256-0AoRmIN1FNlummJSHdysO2IDBHtfNPhVnh9j0lyWNFI=";
   };
 
   build-system = [ poetry-core ];
