From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.qpsolvers: add jaxopt
Date: Tue, 11 Mar 2025 23:02:17 +0000
Message-ID: <389112.patch.1e9604dcc5f6@nixpkgs.nixlore.dev>
In-Reply-To: <389112@nixpkgs.nixlore.dev>
References: <389112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389112/commits/1e9604dcc5f6d877b9b7ee490ce3a6ba7ae268e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qpsolvers/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
index 65a93580217a..d4ceeedd7872 100644
--- a/pkgs/development/python-modules/qpsolvers/default.nix
+++ b/pkgs/development/python-modules/qpsolvers/default.nix
@@ -13,6 +13,7 @@
   daqp,
   ecos,
   gurobipy,
+  jaxopt,
   osqp,
   quadprog,
   scs,
@@ -49,6 +50,7 @@ buildPythonPackage rec {
     ecos = [ ecos ];
     gurobi = [ gurobipy ];
     highs = [ highspy ];
+    jaxopt = [ jaxopt ];
     # mosek = [ cvxopt mosek ];
     osqp = [ osqp ];
     piqp = [ piqp ];
