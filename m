From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] hunspell: add getchoo as maintainer
Date: Sun, 23 Mar 2025 17:59:50 +0000
Message-ID: <392466.patch.c351a7bc9044@nixpkgs.nixlore.dev>
In-Reply-To: <392466@nixpkgs.nixlore.dev>
References: <392466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392466/commits/c351a7bc9044d3f38d88bb72060840af8d428526
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c9bab362ad43e6f2006ec90e25d63ba72c27c9f)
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
