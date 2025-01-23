From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python312Packages.scikit-tda: mark as broken
Date: Thu, 23 Jan 2025 17:05:10 +0000
Message-ID: <376175.patch.eb056f2ab75f@nixpkgs.nixlore.dev>
In-Reply-To: <376175@nixpkgs.nixlore.dev>
References: <376175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376175/commits/eb056f2ab75f61bb8d6407ffb29242308ec4c5dc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-tda/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/scikit-tda/default.nix b/pkgs/development/python-modules/scikit-tda/default.nix
index ea4be734701c..ccf9411a557a 100644
--- a/pkgs/development/python-modules/scikit-tda/default.nix
+++ b/pkgs/development/python-modules/scikit-tda/default.nix
@@ -60,5 +60,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/scikit-tda/scikit-tda";
     license = licenses.mit;
     maintainers = [ ];
+    # No downstream maintainer since 2023, and package is broken since scikit
+    # 1.6.1
+    broken = true;
   };
 }
