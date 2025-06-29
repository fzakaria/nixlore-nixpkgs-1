From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weblate-schemas: 2025.2 -> 2025.4
Date: Sun, 29 Jun 2025 21:37:44 +0000
Message-ID: <421123.patch.03f88630b217@nixpkgs.nixlore.dev>
In-Reply-To: <421123@nixpkgs.nixlore.dev>
References: <421123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421123/commits/03f88630b2179df9744f922254f893326d3f0de7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weblate-schemas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weblate-schemas/default.nix b/pkgs/development/python-modules/weblate-schemas/default.nix
index c46d422612ff..0c9d87bab795 100644
--- a/pkgs/development/python-modules/weblate-schemas/default.nix
+++ b/pkgs/development/python-modules/weblate-schemas/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "weblate-schemas";
-  version = "2025.2";
+  version = "2025.4";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "weblate_schemas";
     inherit version;
-    hash = "sha256-C8+p+NHCAbLnHh8ujV5YdbjFSzXsKAoUyNhM3iIRPG4=";
+    hash = "sha256-SxByzslZ7Hrerrp73DmFlp/yBxjpUxqBNK6le5qhIso=";
   };
 
   build-system = [ setuptools ];
