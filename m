From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qpsolvers: add proxsuite
Date: Fri, 17 Jan 2025 22:29:14 +0000
Message-ID: <374657.patch.559f172e477b@nixpkgs.nixlore.dev>
In-Reply-To: <374657@nixpkgs.nixlore.dev>
References: <374657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374657/commits/559f172e477b94effbfaa4473222196515fcc7c7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qpsolvers/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
index f1b7a77e6367..f5a356c2f4d6 100644
--- a/pkgs/development/python-modules/qpsolvers/default.nix
+++ b/pkgs/development/python-modules/qpsolvers/default.nix
@@ -18,6 +18,7 @@
   scs,
   highspy,
   piqp,
+  proxsuite,
 }:
 buildPythonPackage rec {
   pname = "qpsolvers";
@@ -51,7 +52,7 @@ buildPythonPackage rec {
     # mosek = [ cvxopt mosek ];
     osqp = [ osqp ];
     piqp = [ piqp ];
-    # proxqp = [ proxsuite ];
+    proxqp = [ proxsuite ];
     # qpalm = [ qpalm ];
     quadprog = [ quadprog ];
     scs = [ scs ];
@@ -64,7 +65,9 @@ buildPythonPackage rec {
         ecos
         highs
         osqp
-        piqp # proxqp qpalm
+        piqp
+        proxqp
+        # qpalm
         quadprog
         scs
       ];
