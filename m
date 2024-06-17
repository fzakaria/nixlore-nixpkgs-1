From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.duckduckgo-search: 5.3.1 -> 6.1.6
Date: Mon, 17 Jun 2024 07:38:31 +0000
Message-ID: <320471.patch.a6e7f11acb5b@nixpkgs.nixlore.dev>
In-Reply-To: <320471@nixpkgs.nixlore.dev>
References: <320471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320471/commits/a6e7f11acb5b1449a54a011abfeb68c00e4f519f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/duckduckgo-search/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
index f39a99ed5f30..002769183749 100644
--- a/pkgs/development/python-modules/duckduckgo-search/default.nix
+++ b/pkgs/development/python-modules/duckduckgo-search/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "duckduckgo-search";
-  version = "v5.3.1";
+  version = "v6.1.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,14 +24,13 @@ buildPythonPackage rec {
     owner = "deedy5";
     repo = "duckduckgo_search";
     rev = version;
-    hash = "sha256-T7rlB3dU7y+HbHr1Ss9KkejlXFORhnv9Va7cFTRtfQU=";
+    hash = "sha256-qaF7X1vGiqce4IH4UyOKbgAQx7s9TXPvDeDsG14Wd78=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     click
-    curl-cffi
     orjson
     pyreqwest-impersonate
   ];
