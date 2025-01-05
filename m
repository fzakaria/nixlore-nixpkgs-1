From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashes: 1.1.0 -> 1.1.1
Date: Sun, 05 Jan 2025 13:31:42 +0000
Message-ID: <371135.patch.b540a80105b5@nixpkgs.nixlore.dev>
In-Reply-To: <371135@nixpkgs.nixlore.dev>
References: <371135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371135/commits/b540a80105b5a72be64b8ca58f55a056e7baebe7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hashes/package.nix b/pkgs/by-name/ha/hashes/package.nix
index 3f2ab7034bb3..8eb8f3177509 100644
--- a/pkgs/by-name/ha/hashes/package.nix
+++ b/pkgs/by-name/ha/hashes/package.nix
@@ -21,7 +21,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "hashes";
-  version = "1.1.0";
+  version = "1.1.1";
 
   pyproject = false;
 
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication rec {
     owner = "zefr0x";
     repo = "hashes";
     tag = "v${version}";
-    hash = "sha256-BmfSCHs+JcpsAG8AhaYf+SDFI+LdJKMKgBIodd66qmw=";
+    hash = "sha256-4khMRtKvYQkTwhiqv7FUy/jroGboNTdG1Q6wlTD4cwA=";
   };
 
   nativeBuildInputs = [
