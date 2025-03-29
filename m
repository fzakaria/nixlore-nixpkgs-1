From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.xonsh: 0.19.3 -> 0.19.4
Date: Sat, 29 Mar 2025 09:32:14 +0000
Message-ID: <394245.patch.e45ba49043a8@nixpkgs.nixlore.dev>
In-Reply-To: <394245@nixpkgs.nixlore.dev>
References: <394245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394245/commits/e45ba49043a8c283d96fe659870bb0fb976d7812
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9582f3def358406cbaea25fa92508c0d0b9dfc3d)
---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 2792832429d5..3ada8f2e39df 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "xonsh";
-  version = "0.19.3";
+  version = "0.19.4";
   pyproject = true;
 
   # PyPI package ships incomplete tests
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "xonsh";
     repo = "xonsh";
     tag = version;
-    hash = "sha256-2ZxNVyONA9eFyasMK+49T98zl67/95BNfDp/gINPc1U=";
+    hash = "sha256-gOk0BZNuKsEzs72Lukq7+7vltmtPE75gEs+JyLqBDdc=";
   };
 
   build-system = [
