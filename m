From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.plotly: fixup meta
Date: Wed, 11 Sep 2024 03:42:05 +0000
Message-ID: <341141.patch.ce27c04702f5@nixpkgs.nixlore.dev>
In-Reply-To: <341141@nixpkgs.nixlore.dev>
References: <341141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341141/commits/ce27c04702f5fde8bbf9614daa29504e053a4046
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plotly/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index deb454e0e59a..0ca2cc6c08a0 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -39,11 +39,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "plotly" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python plotting library for collaborative, interactive, publication-quality graphs";
-    downloadPage = "https://github.com/plotly/plotly.py";
     homepage = "https://plot.ly/python/";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ pandapip1 ];
+    downloadPage = "https://github.com/plotly/plotly.py";
+    changelog = "https://github.com/plotly/plotly.py/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pandapip1 ];
   };
 }
