From: "Soussi Mohamed Nour" <88513682+ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dmenu-extended: init at 1.2.1
Date: Wed, 03 Apr 2024 01:37:32 +0000
Message-ID: <301107.patch.30c1750c6f6a@nixpkgs.nixlore.dev>
In-Reply-To: <301107@nixpkgs.nixlore.dev>
References: <301107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301107/commits/30c1750c6f6a6eee45f34fd55a8ccb4af4cd73a9
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmenu-extended/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dm/dmenu-extended/package.nix b/pkgs/by-name/dm/dmenu-extended/package.nix
index 61cdd65633be..2afb80efbfcb 100644
--- a/pkgs/by-name/dm/dmenu-extended/package.nix
+++ b/pkgs/by-name/dm/dmenu-extended/package.nix
@@ -1,8 +1,8 @@
 {
-  lib
-, fetchPypi
-, python3Packages
-, dmenu
+  lib,
+  fetchPypi,
+  python3Packages,
+  dmenu,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -35,5 +35,4 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "dmenu-extended";
     platforms = platforms.unix;
   };
-
 }
