From: "e0" <eliasoderso@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix-tlspol: set mainProgram to postfix-tlspol Solves #415248
Date: Mon, 09 Jun 2025 22:25:54 +0000
Message-ID: <415433.patch.82000d260b90@nixpkgs.nixlore.dev>
In-Reply-To: <415433@nixpkgs.nixlore.dev>
References: <415433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415433/commits/82000d260b9020336a5002c857bbe1095be95c13
X-GitHub-Login: e042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfix-tlspol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
index 8afc3bf69676..f3d2c5a2f0f2 100644
--- a/pkgs/by-name/po/postfix-tlspol/package.nix
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -27,5 +27,6 @@ buildGoModule rec {
     homepage = "https://github.com/Zuplu/postfix-tlspol";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ valodim ];
+    mainProgram = "postfix-tlspol";
   };
 }
