From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/safeeyes/default.nix
Date: Thu, 23 Nov 2023 14:39:36 +0000
Message-ID: <269445.patch.2b52fc516d80@nixpkgs.nixlore.dev>
In-Reply-To: <269445@nixpkgs.nixlore.dev>
References: <269445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269445/commits/2b52fc516d809eadb9dcfe4a1e1b23a10c4e7726
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/applications/misc/safeeyes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/safeeyes/default.nix b/pkgs/applications/misc/safeeyes/default.nix
index d0772eee59c1..39bb82aaaef6 100644
--- a/pkgs/applications/misc/safeeyes/default.nix
+++ b/pkgs/applications/misc/safeeyes/default.nix
@@ -26,7 +26,7 @@ buildPythonApplication rec {
   };
 
   postPatch = ''
-    substituteInPlace setup.py --replace "sys.prefix" "'/'"
+    substituteInPlace setup.py --replace "root_dir = sys.prefix" "root_dir = '/'"
   '';
 
   nativeBuildInputs = [
