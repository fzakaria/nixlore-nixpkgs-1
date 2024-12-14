From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] Update pkgs/development/python-modules/pybcj/default.nix
Date: Sat, 14 Dec 2024 05:03:41 +0000
Message-ID: <365111.patch.d578438ec5ae@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/d578438ec5ae6ebb490e79b0006fe987168c6a77
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/development/python-modules/pybcj/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
index 4bdea24eec46..f9d3ab883c51 100644
--- a/pkgs/development/python-modules/pybcj/default.nix
+++ b/pkgs/development/python-modules/pybcj/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://codeberg.org/miurahr/pybcj";
-    description = "BCJ(Branch-Call-Jump) filter for python";
+    description = "BCJ (Branch-Call-Jump) filter for Python";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ PopeRigby ];
   };
