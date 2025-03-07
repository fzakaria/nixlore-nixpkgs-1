From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.hatch-babel: change maintainer
Date: Fri, 07 Mar 2025 21:23:50 +0000
Message-ID: <388047.patch.93423bdc4e96@nixpkgs.nixlore.dev>
In-Reply-To: <388047@nixpkgs.nixlore.dev>
References: <388047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388047/commits/93423bdc4e96b3ca909a51b784c2020bd260c6b1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatch-babel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hatch-babel/default.nix b/pkgs/development/python-modules/hatch-babel/default.nix
index aa50b406e5ca..c3e54cd69fc6 100644
--- a/pkgs/development/python-modules/hatch-babel/default.nix
+++ b/pkgs/development/python-modules/hatch-babel/default.nix
@@ -33,6 +33,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/NiklasRosenstein/hatch-babel";
     changelog = "https://github.com/NiklasRosenstein/hatch-babel/blob/${src.tag}/.changelog/${src.tag}.toml";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
+    maintainers = with lib.maintainers; [ emaryn ];
   };
 }
