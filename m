From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] frankenphp: add shyim as maintainer
Date: Sat, 02 Dec 2023 14:19:18 +0000
Message-ID: <271678.patch.64a56afce4b8@nixpkgs.nixlore.dev>
In-Reply-To: <271678@nixpkgs.nixlore.dev>
References: <271678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271678/commits/64a56afce4b8629d7a9e9b3958ebbf7eced59c5f
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frankenphp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index 3b45a425c2cf..6ac7fd6a1ae5 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -96,7 +96,7 @@ in buildGoModule rec {
     homepage = "https://github.com/dunglas/frankenphp";
     license = licenses.mit;
     mainProgram = "frankenphp";
-    maintainers = with maintainers; [ gaelreyrol ];
+    maintainers = with maintainers; [ gaelreyrol shyim ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
