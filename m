From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] folly: add emily to maintainers
Date: Tue, 19 Nov 2024 15:13:35 +0000
Message-ID: <357299.patch.0e61fccd4cf0@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/0e61fccd4cf0fa083307929f4e055d5e2d6e0a4d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df175d625e04e14a69fffbc186c3c69d52e825cf)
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
