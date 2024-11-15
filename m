From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] folly: add emily to maintainers
Date: Fri, 15 Nov 2024 16:37:57 +0000
Message-ID: <356219.patch.df175d625e04@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/df175d625e04e14a69fffbc186c3c69d52e825cf
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 86f626fbce77..589c65c6f551 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -198,6 +198,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       abbradar
       pierreis
+      emily
     ];
   };
 })
