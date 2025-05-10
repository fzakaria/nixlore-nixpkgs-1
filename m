From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prawcore: 2.4.0 -> 3.0.2
Date: Sat, 10 May 2025 02:11:23 +0000
Message-ID: <405756.patch.47d55222ee83@nixpkgs.nixlore.dev>
In-Reply-To: <405756@nixpkgs.nixlore.dev>
References: <405756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405756/commits/47d55222ee83457d8831a80df3397ea8a3834067
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prawcore/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/prawcore/default.nix b/pkgs/development/python-modules/prawcore/default.nix
index 83df3edfe4e5..4fa7ff6b90d4 100644
--- a/pkgs/development/python-modules/prawcore/default.nix
+++ b/pkgs/development/python-modules/prawcore/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "prawcore";
-  version = "2.4.0";
+  version = "3.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "praw-dev";
     repo = "prawcore";
     tag = "v${version}";
-    hash = "sha256-tECZRx6VgyiJDKHvj4Rf1sknFqUhz3sDFEsAMOeB7/g=";
+    hash = "sha256-R1nFKypVTKfFQxJ3zSrxwb4Wwat5nARc5MF026qMMyQ=";
   };
 
   nativeBuildInputs = [ flit-core ];
@@ -52,7 +52,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Low-level communication layer for PRAW";
     homepage = "https://praw.readthedocs.org/";
-    changelog = "https://github.com/praw-dev/prawcore/blob/v${version}/CHANGES.rst";
+    changelog = "https://github.com/praw-dev/prawcore/blob/${src.tag}/CHANGES.rst";
     license = licenses.bsd2;
     maintainers = with maintainers; [ fab ];
   };
