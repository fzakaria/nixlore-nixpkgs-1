From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flask-assets: nose to pynose
Date: Mon, 08 Jul 2024 07:00:46 +0000
Message-ID: <325445.patch.45c01508a0dc@nixpkgs.nixlore.dev>
In-Reply-To: <325445@nixpkgs.nixlore.dev>
References: <325445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325445/commits/45c01508a0dca0605559aa21966f6cb229e8c249
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build on python3.12
part of #311054

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/flask-assets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-assets/default.nix b/pkgs/development/python-modules/flask-assets/default.nix
index 966d7db267db..af92ff205418 100644
--- a/pkgs/development/python-modules/flask-assets/default.nix
+++ b/pkgs/development/python-modules/flask-assets/default.nix
@@ -6,7 +6,7 @@
   flask,
   webassets,
   flask-script,
-  nose,
+  pynose,
 }:
 
 buildPythonPackage rec {
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     flask
     webassets
     flask-script
-    nose
+    pynose
   ];
 
   meta = with lib; {
