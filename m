From: "Jonathan Deiss" <jdeiss06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/by-name/do/dotcopy/package.nix
Date: Wed, 06 Mar 2024 01:07:41 +0000
Message-ID: <293622.patch.c256028cafa8@nixpkgs.nixlore.dev>
In-Reply-To: <293622@nixpkgs.nixlore.dev>
References: <293622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293622/commits/c256028cafa814cec38c43d18bcfbece7139cb00
X-GitHub-Login: FireSquid6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/by-name/do/dotcopy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dotcopy/package.nix b/pkgs/by-name/do/dotcopy/package.nix
index 4491e307902a..3035d6ca5cd5 100644
--- a/pkgs/by-name/do/dotcopy/package.nix
+++ b/pkgs/by-name/do/dotcopy/package.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
   };
 
   doCheck = false;
-  vendorSha256 = null;
+  vendorHash = null;
 
   subPackages = [ "." ];
 
