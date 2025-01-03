From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.multimethod: 1.9.1 -> 2.0
Date: Fri, 03 Jan 2025 20:52:29 +0000
Message-ID: <370718.patch.6e0e9592b92d@nixpkgs.nixlore.dev>
In-Reply-To: <370718@nixpkgs.nixlore.dev>
References: <370718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370718/commits/6e0e9592b92dedfb7b4ac00968de81b2bdef8ea0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multimethod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multimethod/default.nix b/pkgs/development/python-modules/multimethod/default.nix
index 613967471228..685c5ecdb9c4 100644
--- a/pkgs/development/python-modules/multimethod/default.nix
+++ b/pkgs/development/python-modules/multimethod/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "multimethod";
-  version = "1.9.1";
+  version = "2.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "coady";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-KfO+6bZOZOv9SWTV4eqJTWb3/PeCpnXknSF47ddZR5o=";
+    hash = "sha256-/91re2K+nVKULJOjDoimpOukQlLlsMS9blkVQWit2eI=";
   };
 
   nativeBuildInputs = [ setuptools ];
