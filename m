From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.qpsolvers: add solvers clarabel and cvxopt
Date: Tue, 06 Feb 2024 20:22:38 +0000
Message-ID: <286802.patch.08f23f9b1d6a@nixpkgs.nixlore.dev>
In-Reply-To: <286802@nixpkgs.nixlore.dev>
References: <286802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286802/commits/08f23f9b1d6ab8bee5b5d5697ff2abba6ad56918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qpsolvers/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
index b7e9d36b4d0c..4fffeaffa4bc 100644
--- a/pkgs/development/python-modules/qpsolvers/default.nix
+++ b/pkgs/development/python-modules/qpsolvers/default.nix
@@ -10,6 +10,8 @@
 , scipy
 
 # solvers
+, clarabel
+, cvxopt
 , daqp
 , ecos
 , osqp
@@ -46,6 +48,8 @@ buildPythonPackage rec {
   ];
 
   passthru.optional-dependencies.solvers = [
+    clarabel
+    cvxopt
     daqp
     ecos
     osqp
