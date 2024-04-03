From: "Soussi Mohamed Nour" <88513682+ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dmenu-extended: init at 1.2.1
Date: Wed, 03 Apr 2024 01:37:30 +0000
Message-ID: <301107.patch.941a92a3ffbc@nixpkgs.nixlore.dev>
In-Reply-To: <301107@nixpkgs.nixlore.dev>
References: <301107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301107/commits/941a92a3ffbc8a144ffac8543f9785bfe42f5493
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/dm/dmenu-extended/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dmenu-extended/package.nix b/pkgs/by-name/dm/dmenu-extended/package.nix
index 842551ec6f1b..9346b92dccf6 100644
--- a/pkgs/by-name/dm/dmenu-extended/package.nix
+++ b/pkgs/by-name/dm/dmenu-extended/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication rec{
   meta = with lib; {
     description = "An extension to dmenu for quickly opening files and folders";
     homepage = "https://github.com/MarkHedleyJones/dmenu-extended";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ ByteSudoer ];
     mainProgram = "dmenu-extended";
     platforms = platforms.unix;
