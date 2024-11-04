From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/no/nordpass/package.nix
Date: Mon, 04 Nov 2024 01:33:25 +0000
Message-ID: <353552.patch.3d759a4c84e6@nixpkgs.nixlore.dev>
In-Reply-To: <353552@nixpkgs.nixlore.dev>
References: <353552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353552/commits/3d759a4c84e64c5600bb6ff9785bc77cbb3819a2
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
 pkgs/by-name/no/nordpass/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 6ab9b758987f..3cc9f4ae920a 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -138,7 +138,7 @@ let
 
     meta = with lib; {
       homepage = "https://nordpass.com/";
-      description = "A secure and simple password manager for a stress-free online experience";
+      description = "Secure and simple password manager for a stress-free online experience";
       license = licenses.unfree;
       mainProgram = "nordpass";
       maintainers = with maintainers; [ coconnor ];
