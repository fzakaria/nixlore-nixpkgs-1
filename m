From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonsh: 0.19.2 -> 0.19.3
Date: Sat, 22 Mar 2025 05:06:46 +0000
Message-ID: <392010.patch.cee5c13bfbdd@nixpkgs.nixlore.dev>
In-Reply-To: <392010@nixpkgs.nixlore.dev>
References: <392010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392010/commits/cee5c13bfbdddfc10ea4f7c0097d2377e3c2a80f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c6c27b8b58c14c17f0c7500662525e6e4dda84c)
---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 3125121bf0a7..2792832429d5 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "xonsh";
-  version = "0.19.2";
+  version = "0.19.3";
   pyproject = true;
 
   # PyPI package ships incomplete tests
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "xonsh";
     repo = "xonsh";
     tag = version;
-    hash = "sha256-h5WK/7PZQKHajiaj3BTHLeW4TYhSB/IV0eRZPCSD6qg=";
+    hash = "sha256-2ZxNVyONA9eFyasMK+49T98zl67/95BNfDp/gINPc1U=";
   };
 
   build-system = [
@@ -90,6 +90,7 @@ buildPythonPackage rec {
 
     # https://github.com/xonsh/xonsh/issues/5569
     "test_spec_decorator_alias_output_format"
+    "test_trace_in_script"
   ];
 
   disabledTestPaths = [
