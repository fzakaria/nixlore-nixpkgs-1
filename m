From: "Ksenia Portu" <ksenia.portu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] fix: Wrong line endings or new final newline
Date: Fri, 19 Apr 2024 15:06:14 +0000
Message-ID: <305326.patch.b6acc1387c95@nixpkgs.nixlore.dev>
In-Reply-To: <305326@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326/commits/b6acc1387c95e05d357401beba17ea596416e2dd
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kiui/default.nix     | 2 +-
 pkgs/development/python-modules/objprint/default.nix | 2 +-
 pkgs/development/python-modules/varname/default.nix  | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kiui/default.nix b/pkgs/development/python-modules/kiui/default.nix
index 3d82bf1d1d6c..d3e42f247f6a 100644
--- a/pkgs/development/python-modules/kiui/default.nix
+++ b/pkgs/development/python-modules/kiui/default.nix
@@ -31,4 +31,4 @@ buildPythonPackage rec {
     description = "A maintained, reusable and trustworthy toolkit for 3D computer vision tasks.";
     license = licenses.asl20;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/objprint/default.nix b/pkgs/development/python-modules/objprint/default.nix
index 8ea9bba666bc..2fe909f91631 100644
--- a/pkgs/development/python-modules/objprint/default.nix
+++ b/pkgs/development/python-modules/objprint/default.nix
@@ -25,4 +25,4 @@ buildPythonPackage rec {
     description = "A library that can print Python objects in human readable format";
     license = licenses.asl20;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/varname/default.nix b/pkgs/development/python-modules/varname/default.nix
index 3a5459279307..2c3a3aa37c1c 100644
--- a/pkgs/development/python-modules/varname/default.nix
+++ b/pkgs/development/python-modules/varname/default.nix
@@ -27,4 +27,4 @@ pythonPackages.buildPythonPackage rec {
     description = "Dark magics about variable names in python.";
     license = licenses.mit;
   };
-}
\ No newline at end of file
+}
