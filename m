From: "purepani" <pani0028@umn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python312Packages.mypy: 1.10.1 -> 1.11.2
Date: Thu, 19 Sep 2024 03:42:47 +0000
Message-ID: <342949.patch.4fef1bd39a67@nixpkgs.nixlore.dev>
In-Reply-To: <342949@nixpkgs.nixlore.dev>
References: <342949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342949/commits/4fef1bd39a67ef5251a26ba0d1be4c6d88a5ac3b
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index 0f264d2c86a1..a75111a7a7cd 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "mypy";
-  version = "1.10.1";
+  version = "1.11.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     owner = "python";
     repo = "mypy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-joV+elRaAICNQHkYuYtTDjvOUkHPsRkG1OLRvdxeIHc=";
+    hash = "sha256-5gfqIBtI/G5HARYdXHjYNYNRxeNgrk9dnpSgvMSu9bw=";
   };
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
@@ -131,6 +131,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Optional static typing for Python";
     homepage = "https://www.mypy-lang.org";
+    changelog = "https://github.com/python/mypy/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
     mainProgram = "mypy";
     maintainers = with maintainers; [ lnl7 ];
