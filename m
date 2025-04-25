From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.restview: fix typo
Date: Fri, 25 Apr 2025 19:16:14 +0000
Message-ID: <401850.patch.724e15d2b259@nixpkgs.nixlore.dev>
In-Reply-To: <401850@nixpkgs.nixlore.dev>
References: <401850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401850/commits/724e15d2b25909a80f1ec29cced9295d23fa814c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/restview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/restview/default.nix b/pkgs/development/python-modules/restview/default.nix
index c9ffbc56b443..40fda528f261 100644
--- a/pkgs/development/python-modules/restview/default.nix
+++ b/pkgs/development/python-modules/restview/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     hash = "sha256-i011oL7Xa2e0Vu9wEfTrbJilVsn4N2Qt8iAscxL8zBo=";
   };
 
-  pythonRelaxDeps = [ "readme-renderer" ];
+  pythonRelaxDeps = [ "readme_renderer" ];
 
   build-system = [ setuptools ];
 
