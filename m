From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.paddlex: 3.0.3 -> 3.1.1
Date: Mon, 07 Jul 2025 20:07:04 +0000
Message-ID: <423306.patch.c1a58dad3405@nixpkgs.nixlore.dev>
In-Reply-To: <423306@nixpkgs.nixlore.dev>
References: <423306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423306/commits/c1a58dad3405ca5c2310e612f8247065ef8ab6a0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PaddlePaddle/PaddleX/compare/refs/tags/v3.0.3...refs/tags/v3.1.1

Changelog: https://github.com/PaddlePaddle/PaddleX/releases/tag/v3.1.1
---
 pkgs/development/python-modules/paddlex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
index ea4bb32e213c..f0e3657e3353 100644
--- a/pkgs/development/python-modules/paddlex/default.nix
+++ b/pkgs/development/python-modules/paddlex/default.nix
@@ -50,14 +50,14 @@ let
 in
 buildPythonPackage rec {
   pname = "paddlex";
-  version = "3.0.3";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PaddlePaddle";
     repo = "PaddleX";
     tag = "v${version}";
-    hash = "sha256-uIpt2I6Lx/nJDh4sZYBI6dL8IveQf6aOxA/9vKFU2nU=";
+    hash = "sha256-vmb1A7AifQmWv31b847hP1lHeBe+ZDEGR3raIGykRoo=";
   };
 
   build-system = [ setuptools ];
