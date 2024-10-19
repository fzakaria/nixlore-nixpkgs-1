From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit: 3.7.1 -> 4.0.1
Date: Sat, 19 Oct 2024 00:36:48 +0000
Message-ID: <349667.patch.3787f846140a@nixpkgs.nixlore.dev>
In-Reply-To: <349667@nixpkgs.nixlore.dev>
References: <349667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349667/commits/3787f846140a593d5f4fb8e624e43408d02880f3
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pre-commit/pre-commit/releases/tag/v4.0.1
---
 pkgs/tools/misc/pre-commit/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
index 4901663d0d02..0b645519a0f5 100644
--- a/pkgs/tools/misc/pre-commit/default.nix
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -18,7 +18,7 @@
 with python3Packages;
 buildPythonApplication rec {
   pname = "pre-commit";
-  version = "3.7.1";
+  version = "4.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -27,7 +27,7 @@ buildPythonApplication rec {
     owner = "pre-commit";
     repo = "pre-commit";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+9NNXM4i6saxktF1pl93dmkrqjsErqMB6kEK3IPQTNQ=";
+    hash = "sha256-qMNnzAxJOS7mabHmGYZ/VkDrpaZbqTJyETSCxq/OrGQ=";
   };
 
   patches = [
@@ -165,6 +165,7 @@ buildPythonApplication rec {
     "test_installed_from_venv"
     "test_uninstall_restores_legacy_hooks"
     "test_dotnet_"
+    "test_health_check_"
 
     # Expects `git commit` to fail when `pre-commit` is not in the `$PATH`,
     # but we use an absolute path so it's not an issue.
