From: "Ksenia Portu" <ksenia.portu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] delete trailing whitespaces
Date: Fri, 19 Apr 2024 15:06:13 +0000
Message-ID: <305326.patch.48b64f94ac05@nixpkgs.nixlore.dev>
In-Reply-To: <305326@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326/commits/48b64f94ac05ccc9540975cd75d4d5bf0250f9b7
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kiui/default.nix     | 3 +--
 pkgs/development/python-modules/objprint/default.nix | 2 +-
 pkgs/development/python-modules/varname/default.nix  | 2 +-
 3 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/kiui/default.nix b/pkgs/development/python-modules/kiui/default.nix
index 59270af9209c..3d82bf1d1d6c 100644
--- a/pkgs/development/python-modules/kiui/default.nix
+++ b/pkgs/development/python-modules/kiui/default.nix
@@ -31,5 +31,4 @@ buildPythonPackage rec {
     description = "A maintained, reusable and trustworthy toolkit for 3D computer vision tasks.";
     license = licenses.asl20;
   };
-}
-
+}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/objprint/default.nix b/pkgs/development/python-modules/objprint/default.nix
index 2fe909f91631..8ea9bba666bc 100644
--- a/pkgs/development/python-modules/objprint/default.nix
+++ b/pkgs/development/python-modules/objprint/default.nix
@@ -25,4 +25,4 @@ buildPythonPackage rec {
     description = "A library that can print Python objects in human readable format";
     license = licenses.asl20;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/varname/default.nix b/pkgs/development/python-modules/varname/default.nix
index 2c3a3aa37c1c..3a5459279307 100644
--- a/pkgs/development/python-modules/varname/default.nix
+++ b/pkgs/development/python-modules/varname/default.nix
@@ -27,4 +27,4 @@ pythonPackages.buildPythonPackage rec {
     description = "Dark magics about variable names in python.";
     license = licenses.mit;
   };
-}
+}
\ No newline at end of file
