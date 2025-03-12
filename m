From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jeepney: 0.8.0 -> 0.9.0
Date: Wed, 12 Mar 2025 17:41:10 +0000
Message-ID: <389294.patch.53b5337477e6@nixpkgs.nixlore.dev>
In-Reply-To: <389294@nixpkgs.nixlore.dev>
References: <389294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389294/commits/53b5337477e6f34ad297a0ba2ac3c777e03a7095
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/takluyver/jeepney/-/blob/0.9/docs/release-notes.rst

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/jeepney/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jeepney/default.nix b/pkgs/development/python-modules/jeepney/default.nix
index fafcfb0df3d8..325342ea5c11 100644
--- a/pkgs/development/python-modules/jeepney/default.nix
+++ b/pkgs/development/python-modules/jeepney/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "jeepney";
-  version = "0.8.0";
+  version = "0.9.0";
 
   disabled = pythonOlder "3.7";
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5efe48d255973902f6badc3ce55e2aa6c5c3b3bc642059ef3a91247bcfcc5806";
+    hash = "sha256-zw6ehFYiuB5KKN+UxANFQAJW7GCNDlW7ij/qqRY/VzI=";
   };
 
   nativeBuildInputs = [ flit-core ];
