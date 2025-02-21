From: "Abel Tavares" <abelst9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] final-adjustments
Date: Fri, 21 Feb 2025 10:08:43 +0000
Message-ID: <383880.patch.91155d416d73@nixpkgs.nixlore.dev>
In-Reply-To: <383880@nixpkgs.nixlore.dev>
References: <383880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383880/commits/91155d416d73e00036937318f7a703613dec45dc
X-GitHub-Login: abeltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipenv/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pipenv/package.nix b/pkgs/by-name/pi/pipenv/package.nix
index e2dd77df9ccc..5bc69c40f438 100644
--- a/pkgs/by-name/pi/pipenv/package.nix
+++ b/pkgs/by-name/pi/pipenv/package.nix
@@ -6,8 +6,8 @@
   installShellFiles,
   pipenv,
   runCommand,
-  writableTmpDirAsHomeHook,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 with python3.pkgs;
@@ -71,10 +71,9 @@ buildPythonApplication rec {
     pytest-cov-stub
     pytz
     requests
-    writableTmpDirAsHomeHook
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
-
   versionCheckProgramArg = [ "--version" ];
 
   disabledTests = [
