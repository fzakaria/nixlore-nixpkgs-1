From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymunk: 6.9.0 -> 6.10.0
Date: Sun, 05 Jan 2025 16:08:06 +0000
Message-ID: <371168.patch.98b446e16609@nixpkgs.nixlore.dev>
In-Reply-To: <371168@nixpkgs.nixlore.dev>
References: <371168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371168/commits/98b446e16609566b0237963240a3094e5af52149
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymunk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymunk/default.nix b/pkgs/development/python-modules/pymunk/default.nix
index f249e0cd39e3..8c834472dc03 100644
--- a/pkgs/development/python-modules/pymunk/default.nix
+++ b/pkgs/development/python-modules/pymunk/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pymunk";
-  version = "6.9.0";
+  version = "6.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dl98VhqFmhtWW8UXpHzDmS1iWOhg+RdMUzAzwhivY8M=";
+    hash = "sha256-YvfHJHwFuEQfsOGTdTLD07nCGkaqSPOIHPXIks8qyyU=";
   };
 
   nativeBuildInputs = [ cffi ];
