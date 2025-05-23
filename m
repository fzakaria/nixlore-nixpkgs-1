From: "Cameron Yule" <cameron@cameronyule.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.mlx: 0.25.2 -> 0.26.3
Date: Fri, 23 May 2025 15:51:28 +0000
Message-ID: <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
In-Reply-To: <410209@nixpkgs.nixlore.dev>
References: <410209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410209/commits/cfe1e8cfb87745d454a58a1f8a23fe4b9bd4f066
X-GitHub-Login: cameronyule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index 047352d8fe25..b05c0224608b 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -36,14 +36,14 @@ let
 
   mlx = buildPythonPackage rec {
     pname = "mlx";
-    version = "0.25.2";
+    version = "0.26.3";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "ml-explore";
       repo = "mlx";
       tag = "v${version}";
-      hash = "sha256-fkf/kKATr384WduFG/X81c5InEAZq5u5+hwrAJIg7MI=";
+      hash = "sha256-hbqV/2KYGJ1gyExZd5bgaxTdhl5+Gext+U/+1KAztMU=";
     };
 
     patches = [
