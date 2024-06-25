From: "illfygli" <owl@u8.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove myself from oil package
Date: Tue, 25 Jun 2024 10:35:58 +0000
Message-ID: <322371.patch.6ad03cd621bc@nixpkgs.nixlore.dev>
In-Reply-To: <322371@nixpkgs.nixlore.dev>
References: <322371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322371/commits/6ad03cd621bc9c6d36a7269670437f302e65f25d
X-GitHub-Login: illfygli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oil/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oi/oil/package.nix b/pkgs/by-name/oi/oil/package.nix
index ef32db45e797..3cce7d592fee 100644
--- a/pkgs/by-name/oi/oil/package.nix
+++ b/pkgs/by-name/oi/oil/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     ];
 
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ alva melkor333 ];
+    maintainers = with lib.maintainers; [ melkor333 ];
     changelog = "https://www.oilshell.org/release/${version}/changelog.html";
   };
 
