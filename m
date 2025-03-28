From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.ezdxf: 1.3.2 -> 1.4.0
Date: Fri, 28 Mar 2025 07:56:54 +0000
Message-ID: <393920.patch.14b99b1c3919@nixpkgs.nixlore.dev>
In-Reply-To: <393920@nixpkgs.nixlore.dev>
References: <393920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393920/commits/14b99b1c3919df545d599860656085d5e02ac7cc
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mozman/ezdxf/blob/refs/tags/v1.4.0/notes/pages/CHANGELOG.md
https://github.com/mozman/ezdxf/compare/refs/tags/v1.3.2...refs/tags/v1.4.0
---
 pkgs/development/python-modules/ezdxf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index fdc2702fc878..f80e7513d655 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -18,7 +18,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.3.2";
+  version = "1.4.0";
   pname = "ezdxf";
 
   pyproject = true;
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "mozman";
     repo = "ezdxf";
     tag = "v${version}";
-    hash = "sha256-BzdLl2GjLh2ABJzJ6bhdbic9jlSABIVR3XGrYiLJHa0=";
+    hash = "sha256-p8wvnBIOOcZ8XKPN1b9wsWF9eutSNeeoGSkgLfA/kjQ=";
   };
 
   dependencies = [
