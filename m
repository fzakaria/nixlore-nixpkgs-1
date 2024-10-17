From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/40] python312Packages.iocapture: pytest-cov -> pytest-cov-stub
Date: Thu, 17 Oct 2024 16:40:37 +0000
Message-ID: <349324.patch.8ebf13b49711@nixpkgs.nixlore.dev>
In-Reply-To: <349324@nixpkgs.nixlore.dev>
References: <349324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349324/commits/8ebf13b49711009445948a328ce3d61fb78226eb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iocapture/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iocapture/default.nix b/pkgs/development/python-modules/iocapture/default.nix
index a36a01eeeead..0e44cad6916b 100644
--- a/pkgs/development/python-modules/iocapture/default.nix
+++ b/pkgs/development/python-modules/iocapture/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   flexmock,
   pytest,
-  pytest-cov,
+  pytest-cov-stub,
   six,
 }:
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     flexmock
     pytest
-    pytest-cov
+    pytest-cov-stub
     six
   ];
 
