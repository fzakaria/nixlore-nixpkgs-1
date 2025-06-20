From: "e0" <eliasoderso@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] postfix-tlspol: set mainProgram to postfix-tlspol Solves #415248
Date: Fri, 20 Jun 2025 13:05:02 +0000
Message-ID: <418438.patch.eb9771c75cb6@nixpkgs.nixlore.dev>
In-Reply-To: <418438@nixpkgs.nixlore.dev>
References: <418438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418438/commits/eb9771c75cb69d89920954020e849fcfb646a293
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82000d260b9020336a5002c857bbe1095be95c13)
---
 pkgs/by-name/po/postfix-tlspol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
index ba26295d9d13..7cb09d015092 100644
--- a/pkgs/by-name/po/postfix-tlspol/package.nix
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -27,5 +27,6 @@ buildGoModule rec {
     homepage = "https://github.com/Zuplu/postfix-tlspol";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ valodim ];
+    mainProgram = "postfix-tlspol";
   };
 }
