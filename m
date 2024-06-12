From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] hunspell: add getchoo as maintainer
Date: Wed, 12 Jun 2024 04:42:21 +0000
Message-ID: <319218.patch.8c9bab362ad4@nixpkgs.nixlore.dev>
In-Reply-To: <319218@nixpkgs.nixlore.dev>
References: <319218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319218/commits/8c9bab362ad43e6f2006ec90e25d63ba72c27c9f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
index f1cf30525653..c85963a420dc 100644
--- a/pkgs/development/libraries/hunspell/default.nix
+++ b/pkgs/development/libraries/hunspell/default.nix
@@ -75,6 +75,6 @@ stdenv.mkDerivation rec {
       lgpl21
       mpl11
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ getchoo ];
   };
 }
