From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashes: 1.1.0 -> 1.1.1
Date: Mon, 06 Jan 2025 12:22:49 +0000
Message-ID: <371417.patch.1fc14d10e860@nixpkgs.nixlore.dev>
In-Reply-To: <371417@nixpkgs.nixlore.dev>
References: <371417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371417/commits/1fc14d10e860db135027f143daa3028908083f8b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hashes/package.nix b/pkgs/by-name/ha/hashes/package.nix
index a1937d82f5b7..8eb8f3177509 100644
--- a/pkgs/by-name/ha/hashes/package.nix
+++ b/pkgs/by-name/ha/hashes/package.nix
@@ -21,15 +21,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "hashes";
-  version = "1.1.0";
+  version = "1.1.1";
 
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "zefr0x";
     repo = "hashes";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-BmfSCHs+JcpsAG8AhaYf+SDFI+LdJKMKgBIodd66qmw=";
+    tag = "v${version}";
+    hash = "sha256-4khMRtKvYQkTwhiqv7FUy/jroGboNTdG1Q6wlTD4cwA=";
   };
 
   nativeBuildInputs = [
