From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygreat: 2024.0.2 -> 2024.0.3
Date: Fri, 27 Dec 2024 04:11:42 +0000
Message-ID: <368484.patch.66865d9ab033@nixpkgs.nixlore.dev>
In-Reply-To: <368484@nixpkgs.nixlore.dev>
References: <368484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368484/commits/66865d9ab033932867efb3590056cf2bbf8b1690
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygreat/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygreat/default.nix b/pkgs/development/python-modules/pygreat/default.nix
index d10685b810c5..7497a733322f 100644
--- a/pkgs/development/python-modules/pygreat/default.nix
+++ b/pkgs/development/python-modules/pygreat/default.nix
@@ -10,15 +10,15 @@
 
 buildPythonPackage rec {
   pname = "pygreat";
-  version = "2024.0.2";
+  version = "2024.0.3";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "greatscottgadgets";
     repo = "libgreat";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-yYp+2y4QIOykkrObWaXbZMMc2fsRn/+tGWqySA7V534=";
+    tag = "v${version}";
+    hash = "sha256-dJqL85mx1zGYUpMxDa83hNRr7eUn5NNfWXullGFQK70=";
   };
 
   sourceRoot = "${src.name}/host";
