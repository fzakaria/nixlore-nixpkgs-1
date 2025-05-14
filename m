From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sklearn-deap: mark as broken
Date: Wed, 14 May 2025 23:33:21 +0000
Message-ID: <407199.patch.d0858d8c5861@nixpkgs.nixlore.dev>
In-Reply-To: <407199@nixpkgs.nixlore.dev>
References: <407199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407199/commits/d0858d8c586111033bef6372dcfe6bff8b2082dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sklearn-deap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/sklearn-deap/default.nix b/pkgs/development/python-modules/sklearn-deap/default.nix
index 00d5dd7a784e..7de79db3f8b1 100644
--- a/pkgs/development/python-modules/sklearn-deap/default.nix
+++ b/pkgs/development/python-modules/sklearn-deap/default.nix
@@ -51,5 +51,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/rsteca/sklearn-deap";
     license = licenses.mit;
     maintainers = with maintainers; [ psyanticy ];
+    broken = true; # incompatible with scikit-learn >= 1.6
   };
 }
