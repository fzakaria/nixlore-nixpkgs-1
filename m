From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.ezdxf: 1.4.0 -> 1.4.3
Date: Fri, 28 Mar 2025 07:56:59 +0000
Message-ID: <393920.patch.e399337de652@nixpkgs.nixlore.dev>
In-Reply-To: <393920@nixpkgs.nixlore.dev>
References: <393920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393920/commits/e399337de6527a12d2ac90c327c908366c3239c2
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mozman/ezdxf/blob/refs/tags/v1.4.3/notes/pages/CHANGELOG.md
https://github.com/mozman/ezdxf/compare/refs/tags/v1.4.0...refs/tags/v1.4.3
---
 pkgs/development/python-modules/ezdxf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index 9163f7142955..1b3d99e467be 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -22,7 +22,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.4.0";
+  version = "1.4.3";
   pname = "ezdxf";
 
   pyproject = true;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "mozman";
     repo = "ezdxf";
     tag = "v${version}";
-    hash = "sha256-p8wvnBIOOcZ8XKPN1b9wsWF9eutSNeeoGSkgLfA/kjQ=";
+    hash = "sha256-v/xW/Tg3OgzwvSNy3cfkxzf6R33ZvW4VE8k7MB+rM+w=";
   };
 
   nativeBuildInputs = lib.optionals withGui [ qt6.wrapQtAppsHook ];
