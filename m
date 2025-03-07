From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.xkcdpass: 1.19.9 -> 1.20.0
Date: Fri, 07 Mar 2025 16:45:44 +0000
Message-ID: <387955.patch.f74aa0774010@nixpkgs.nixlore.dev>
In-Reply-To: <387955@nixpkgs.nixlore.dev>
References: <387955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387955/commits/f74aa0774010f2617d3e4901cc4265f53df031cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xkcdpass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xkcdpass/default.nix b/pkgs/development/python-modules/xkcdpass/default.nix
index 709a26328ac4..8396a24af02d 100644
--- a/pkgs/development/python-modules/xkcdpass/default.nix
+++ b/pkgs/development/python-modules/xkcdpass/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "xkcdpass";
-  version = "1.19.9";
+  version = "1.20.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qU+HG9qHBmjlxl64QpbpOWADYt8swDa5HFyjgVvSktc=";
+    hash = "sha256-tav9fStZzdpZ+Tf7IiEKxGSa0NLgnh+Hv+dKVOI60Yo=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
