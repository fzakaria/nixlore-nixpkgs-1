From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] Update pkgs/by-name/ma/managerio/package.nix
Date: Wed, 25 Dec 2024 15:00:09 +0000
Message-ID: <368140.patch.e695ec73d78b@nixpkgs.nixlore.dev>
In-Reply-To: <368140@nixpkgs.nixlore.dev>
References: <368140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368140/commits/e695ec73d78b526877e84e42a94f82b31cf719d6
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/ma/managerio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
index cc4563d3f3be..7aa958848bd2 100644
--- a/pkgs/by-name/ma/managerio/package.nix
+++ b/pkgs/by-name/ma/managerio/package.nix
@@ -11,7 +11,7 @@ appimageTools.wrapType2 rec {
     hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
   };
   meta = {
-    description = "Accounting software. Available for Windows, Mac and Linux.";
+    description = "Free accounting software for Windows, Mac and Linux";
     homepage = "https://www.manager.io/";
     maintainers = with lib.maintainers; [ darwincereska ];
   };
