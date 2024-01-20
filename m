From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] xonsh: 0.14.1 -> 0.14.2
Date: Sat, 20 Jan 2024 15:56:28 +0000
Message-ID: <282368.patch.3a16575e186b@nixpkgs.nixlore.dev>
In-Reply-To: <282368@nixpkgs.nixlore.dev>
References: <282368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282368/commits/3a16575e186b7f25ee283ca6c688dd86ba76d835
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index d063fef2a211..8d18aab012a9 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "xonsh";
-  version = "0.14.1";
+  version = "0.14.2";
 in
 python3.pkgs.buildPythonApplication {
   inherit pname version;
@@ -21,7 +21,7 @@ python3.pkgs.buildPythonApplication {
     owner = "xonsh";
     repo = "xonsh";
     rev = "refs/tags/${version}";
-    hash = "sha256-/ZA9GwvCnCogesG7XYHuWb8f0i0P7utX1T8ei/bhrBI=";
+    hash = "sha256-e/7Qs1zDGCs+JvhFOa+koZj2cmmSZgZL1rCMbRZuaTE=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
