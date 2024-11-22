From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymanopt: 2.2.0-unstable-2024-07-10 -> 2.2.1
Date: Fri, 22 Nov 2024 19:11:09 +0000
Message-ID: <358232.patch.80947c24a8ce@nixpkgs.nixlore.dev>
In-Reply-To: <358232@nixpkgs.nixlore.dev>
References: <358232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358232/commits/80947c24a8ce08e53ce407870fe4bf3a1dd76ade
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymanopt/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
index 0172ecc6540d..20cac6031746 100644
--- a/pkgs/development/python-modules/pymanopt/default.nix
+++ b/pkgs/development/python-modules/pymanopt/default.nix
@@ -13,16 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pymanopt";
-  version = "2.2.0-unstable-2024-07-10";
+  version = "2.2.1";
   pyproject = true;
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = "2.2.0";
-
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = "1de3b6f47258820fdc072fceaeaa763b9fd263b0";
-    hash = "sha256-j/fVeMgoLLBgRYFtSj2ZyNJb8iuWlnn2/YpBqUoCAFk=";
+    tag = version;
+    hash = "sha256-LOEulticgCWZBCf3qj5KFBHt0lMd4H85368IhG3DQ4g=";
   };
 
   preConfigure = ''
