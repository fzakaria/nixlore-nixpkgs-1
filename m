From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/torch-cluster/default.nix
Date: Wed, 05 Mar 2025 19:47:04 +0000
Message-ID: <387371.patch.ec8ddfab7100@nixpkgs.nixlore.dev>
In-Reply-To: <387371@nixpkgs.nixlore.dev>
References: <387371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387371/commits/ec8ddfab71003f014c388fea0148bffec98603bd
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/development/python-modules/torch-cluster/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch-cluster/default.nix b/pkgs/development/python-modules/torch-cluster/default.nix
index 54a5d5e3079b..99916962c5dc 100644
--- a/pkgs/development/python-modules/torch-cluster/default.nix
+++ b/pkgs/development/python-modules/torch-cluster/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
   meta = {
     description = "PyTorch Extension Library for High-Performance Clustering Algorithms";
     homepage = "https://github.com/rusty1s/pytorch_cluster";
-    license = licenses.mit;
+    license = lib.licenses.mit;
   };
 }
