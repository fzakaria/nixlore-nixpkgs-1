From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/torch-cluster/default.nix
Date: Wed, 05 Mar 2025 19:47:03 +0000
Message-ID: <387371.patch.ad44b78e700a@nixpkgs.nixlore.dev>
In-Reply-To: <387371@nixpkgs.nixlore.dev>
References: <387371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387371/commits/ad44b78e700a5a1a4b6306a161eba44bc48ceceb
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/development/python-modules/torch-cluster/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch-cluster/default.nix b/pkgs/development/python-modules/torch-cluster/default.nix
index f9d7a6311e85..54a5d5e3079b 100644
--- a/pkgs/development/python-modules/torch-cluster/default.nix
+++ b/pkgs/development/python-modules/torch-cluster/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "torch_cluster" ];
 
-  meta = with lib; {
+  meta = {
     description = "PyTorch Extension Library for High-Performance Clustering Algorithms";
     homepage = "https://github.com/rusty1s/pytorch_cluster";
     license = licenses.mit;
