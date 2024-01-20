From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] xonsh: 0.14.2 -> 0.14.3
Date: Sat, 20 Jan 2024 15:56:29 +0000
Message-ID: <282368.patch.0df4b59d0cac@nixpkgs.nixlore.dev>
In-Reply-To: <282368@nixpkgs.nixlore.dev>
References: <282368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282368/commits/0df4b59d0cacc55d32137cd8e6d93b83481f6575
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 8d18aab012a9..0151e46e1d30 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "xonsh";
-  version = "0.14.2";
+  version = "0.14.3";
 in
 python3.pkgs.buildPythonApplication {
   inherit pname version;
@@ -21,7 +21,7 @@ python3.pkgs.buildPythonApplication {
     owner = "xonsh";
     repo = "xonsh";
     rev = "refs/tags/${version}";
-    hash = "sha256-e/7Qs1zDGCs+JvhFOa+koZj2cmmSZgZL1rCMbRZuaTE=";
+    hash = "sha256-Um39iqHfv0pX8CpLaZOLZ1M3F4LEVnJYpN5iXXf4VxI=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
