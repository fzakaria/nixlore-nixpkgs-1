From: "Jan van Esdonk" <jan+dev@vanesdonk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.dask-expr: fix src hash
Date: Wed, 22 May 2024 21:11:00 +0000
Message-ID: <313790.patch.8212628254fc@nixpkgs.nixlore.dev>
In-Reply-To: <313790@nixpkgs.nixlore.dev>
References: <313790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313790/commits/8212628254fceb6242130da9eedba952ba306962
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-expr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dask-expr/default.nix b/pkgs/development/python-modules/dask-expr/default.nix
index 457a2b5ddf33..ea2de99a21e2 100644
--- a/pkgs/development/python-modules/dask-expr/default.nix
+++ b/pkgs/development/python-modules/dask-expr/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "dask";
     repo = "dask-expr";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ltsRKbb/p+qHeNiX0oeZUKbbjPoPxSM4uFnWUFqoqhc=";
+    hash = "sha256-N+hvalSn8mwlAaN3Xhu+YxECORfLN4UHutwmeiGR9WI=";
   };
 
   postPatch = ''
