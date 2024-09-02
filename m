From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.weblate-language-data: 2024.5 -> 2024.6
Date: Mon, 02 Sep 2024 10:16:33 +0000
Message-ID: <338976.patch.04430ff20a49@nixpkgs.nixlore.dev>
In-Reply-To: <338976@nixpkgs.nixlore.dev>
References: <338976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338976/commits/04430ff20a49557a73abe42e53eb8c721a8c9c73
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weblate-language-data/default.nix       | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/weblate-language-data/default.nix b/pkgs/development/python-modules/weblate-language-data/default.nix
index 1566f83019dc..98740f668d17 100644
--- a/pkgs/development/python-modules/weblate-language-data/default.nix
+++ b/pkgs/development/python-modules/weblate-language-data/default.nix
@@ -8,16 +8,17 @@
 
 buildPythonPackage rec {
   pname = "weblate-language-data";
-  version = "2024.5";
+  version = "2024.6";
   pyproject = true;
-  build-system = [ setuptools ];
 
   src = fetchPypi {
     pname = "weblate_language_data";
     inherit version;
-    hash = "sha256-kDt5ZF8cFH6HoQVlGX+jbchbwVCUIvmxHsCY3hjtjDM=";
+    hash = "sha256-FGLrjptIqMeKAV/O2H6ZcP+uGcr1ghqIxAHsYnOpVxg=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [ translate-toolkit ];
 
   # No tests
