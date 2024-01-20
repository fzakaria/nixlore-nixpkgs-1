From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] xonsh: 0.14.0 -> 0.14.1
Date: Sat, 20 Jan 2024 15:56:27 +0000
Message-ID: <282368.patch.df53c903d62f@nixpkgs.nixlore.dev>
In-Reply-To: <282368@nixpkgs.nixlore.dev>
References: <282368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282368/commits/df53c903d62fe2eab80396555ebbd9431b9ff845
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 2eb1182b148b..d063fef2a211 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "xonsh";
-  version = "0.14.0";
+  version = "0.14.1";
 in
 python3.pkgs.buildPythonApplication {
   inherit pname version;
@@ -21,7 +21,7 @@ python3.pkgs.buildPythonApplication {
     owner = "xonsh";
     repo = "xonsh";
     rev = "refs/tags/${version}";
-    hash = "sha256-ZrPKKa/vl06QAjGr16ZzKF/DAByFHr6ze2WVOCa+wf8=";
+    hash = "sha256-/ZA9GwvCnCogesG7XYHuWb8f0i0P7utX1T8ei/bhrBI=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
