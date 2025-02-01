From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] oterm: 0.7.3 -> 0.8.0
Date: Sat, 01 Feb 2025 01:30:34 +0000
Message-ID: <378400.patch.47a985496972@nixpkgs.nixlore.dev>
In-Reply-To: <378400@nixpkgs.nixlore.dev>
References: <378400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378400/commits/47a98549697263e82475b06fbaa240f1bbf99ddb
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/oterm/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index bb998fba57ce..bfa58eeb2bbd 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "oterm";
-  version = "0.7.3";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ggozad";
     repo = "oterm";
     tag = version;
-    hash = "sha256-COIvnn6qDG9srv4ByWTBoRHfIva3a2dLS+yIZDguo+M=";
+    hash = "sha256-YKzC7GzRMFQ3zuVrbsiKCW9o8iCAR3PzSYP1ufRspDQ=";
   };
 
   pythonRelaxDeps = [
@@ -33,6 +33,7 @@ python3Packages.buildPythonApplication rec {
     aiosql
     aiosqlite
     httpx
+    mcp
     ollama
     packaging
     pillow
