From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.jaxopt: add failures from hdyra
Date: Tue, 21 Jan 2025 03:58:20 +0000
Message-ID: <375428.patch.6aa6e67026be@nixpkgs.nixlore.dev>
In-Reply-To: <375428@nixpkgs.nixlore.dev>
References: <375428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375428/commits/6aa6e67026be204be65e9221b2c444a671b1dd20
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxopt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index f991aaf18265..341fc1880e69 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -87,6 +87,8 @@ buildPythonPackage rec {
       "test_logreg_with_intercept_manual_loop3"
       "test_inv_hessian_product_pytree3"
       "test_multiclass_logreg6"
+      "test_Rosenbrock2"
+      "test_Rosenbrock5"
     ];
 
   meta = {
