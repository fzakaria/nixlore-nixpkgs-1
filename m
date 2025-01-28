From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.prawcore: 2.4.0 -> 3.0.2
Date: Tue, 28 Jan 2025 18:21:20 +0000
Message-ID: <377602.patch.ee4ef6b1c4e5@nixpkgs.nixlore.dev>
In-Reply-To: <377602@nixpkgs.nixlore.dev>
References: <377602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377602/commits/ee4ef6b1c4e51971ed9472d743b5f2eaac523da2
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
