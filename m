From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pysolr: 3.9.0 -> 3.10.0
Date: Thu, 19 Sep 2024 02:49:57 +0000
Message-ID: <342937.patch.ef80f2e82123@nixpkgs.nixlore.dev>
In-Reply-To: <342937@nixpkgs.nixlore.dev>
References: <342937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342937/commits/ef80f2e82123ebca350adf47731e5305bb066a04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysolr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysolr/default.nix b/pkgs/development/python-modules/pysolr/default.nix
index 0ea9ceb5eca9..5a9a711f2815 100644
--- a/pkgs/development/python-modules/pysolr/default.nix
+++ b/pkgs/development/python-modules/pysolr/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "pysolr";
-  version = "3.9.0";
+  version = "3.10.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1rj5jmscvxjwcmlfi6hmkj44l4x6n3ln5p7d8d18j566hzmmzw3f";
+    sha256 = "sha256-EntKLdFpI0rLFYZkOmzR4+lLkXkh5pv1adeyoqoO9Ak=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
