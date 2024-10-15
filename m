From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python312Packages.duckduckgo-search: 6.2.13 -> 6.3.2
Date: Tue, 15 Oct 2024 16:46:50 +0000
Message-ID: <348827.patch.8acc475795c7@nixpkgs.nixlore.dev>
In-Reply-To: <348827@nixpkgs.nixlore.dev>
References: <348827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348827/commits/8acc475795c7bb275cee5819f525609ccb7a87a1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/duckduckgo-search/default.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
index 2dbb14050aad..f46263cc70b2 100644
--- a/pkgs/development/python-modules/duckduckgo-search/default.nix
+++ b/pkgs/development/python-modules/duckduckgo-search/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   pythonOlder,
   setuptools,
-  pyreqwest-impersonate,
+  primp,
 
   # Optional dependencies
   lxml,
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "duckduckgo-search";
-  version = "6.2.13";
+  version = "6.3.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,14 +22,14 @@ buildPythonPackage rec {
     owner = "deedy5";
     repo = "duckduckgo_search";
     rev = "refs/tags/v${version}";
-    hash = "sha256-KRg6Rya3qhp8VUb1rdDWulGzfY7LEzuCD9HyF48LdOo=";
+    hash = "sha256-5AuPAv78ePrnCr5L4CfIu/fq7Ha19zC78zg8JLu3U2A=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     click
-    pyreqwest-impersonate
+    primp
   ];
 
   optional-dependencies = {
