From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.astropy: move stdenv argument above
Date: Wed, 22 Jan 2025 11:10:54 +0000
Message-ID: <375791.patch.f83f1823dec7@nixpkgs.nixlore.dev>
In-Reply-To: <375791@nixpkgs.nixlore.dev>
References: <375791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375791/commits/f83f1823dec719f777f07cd936922f18cd3b5308
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index 14a80754198b..c17d0eda05cc 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -6,6 +6,7 @@
   pythonOlder,
 
   # build time
+  stdenv,
   cython,
   extension-helpers,
   setuptools,
@@ -43,7 +44,6 @@
 
   # testing
   pytestCheckHook,
-  stdenv,
   pytest-xdist,
   pytest-astropy-header,
   pytest-astropy,
