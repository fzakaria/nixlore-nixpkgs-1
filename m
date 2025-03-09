From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: higher quality notebook icon
Date: Sun, 09 Mar 2025 03:27:24 +0000
Message-ID: <388355.patch.7b58756c0386@nixpkgs.nixlore.dev>
In-Reply-To: <388355@nixpkgs.nixlore.dev>
References: <388355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388355/commits/7b58756c0386b786a4c3906ca6ffca68406fc18d
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icon found [here](https://github.com/sagemath/sage/blob/master/src/sage/ext_data/notebook-ipython/logo-64x64.png).
---
 pkgs/by-name/sa/sage/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
index b8888c50e8af..0244119055cd 100644
--- a/pkgs/by-name/sa/sage/package.nix
+++ b/pkgs/by-name/sa/sage/package.nix
@@ -47,9 +47,8 @@ let
       "{connection_file}"
     ];
     language = "sage";
-    # just one 16x16 logo is available
-    logo32 = "${sage-src}/src/doc/common/static/sageicon.png";
-    logo64 = "${sage-src}/src/doc/common/static/sageicon.png";
+    logo32 = "${sage-src}/src/sage/ext_data/notebook-ipython/logo-64x64.png";
+    logo64 = "${sage-src}/src/sage/ext_data/notebook-ipython/logo-64x64.png";
   };
 
   jupyter-kernel-specs = pkgs.jupyter-kernel.create {
