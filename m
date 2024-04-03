From: "Soussi Mohamed Nour" <88513682+ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dmenu-extended: init at 1.2.1
Date: Wed, 03 Apr 2024 01:37:31 +0000
Message-ID: <301107.patch.bd91cf98023f@nixpkgs.nixlore.dev>
In-Reply-To: <301107@nixpkgs.nixlore.dev>
References: <301107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301107/commits/bd91cf98023f973fffb10915d53e7747e834547a
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/dm/dmenu-extended/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dmenu-extended/package.nix b/pkgs/by-name/dm/dmenu-extended/package.nix
index 9346b92dccf6..61cdd65633be 100644
--- a/pkgs/by-name/dm/dmenu-extended/package.nix
+++ b/pkgs/by-name/dm/dmenu-extended/package.nix
@@ -5,7 +5,7 @@
 , dmenu
 }:
 
-python3Packages.buildPythonApplication rec{
+python3Packages.buildPythonApplication rec {
 
   pname = "dmenu-extended";
   version = "1.2.1";
