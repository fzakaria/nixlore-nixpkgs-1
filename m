From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.cpe: init at 1.2.1
Date: Sun, 07 Jul 2024 06:54:12 +0000
Message-ID: <325189.patch.20149e0ee609@nixpkgs.nixlore.dev>
In-Reply-To: <325189@nixpkgs.nixlore.dev>
References: <325189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325189/commits/20149e0ee609883dc75b68b2480553cba75421af
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
index 692cf5b6b604..c7550cb55a93 100644
--- a/pkgs/development/python-modules/cpe/default.nix
+++ b/pkgs/development/python-modules/cpe/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildPythonPackage, sphinx, setuptools }:
+{ lib, fetchFromGitHub, buildPythonPackage, setuptools, sphinx }:
 
 buildPythonPackage rec {
   pname = "cpe";
