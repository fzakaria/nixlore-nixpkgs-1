From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immersed: rename pname of immersed attribute
Date: Thu, 17 Oct 2024 04:07:16 +0000
Message-ID: <349195.patch.5e49be88b321@nixpkgs.nixlore.dev>
In-Reply-To: <349195@nixpkgs.nixlore.dev>
References: <349195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349195/commits/5e49be88b32199eb5c0e35d53189ae6187523f97
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immersed/package.nix b/pkgs/by-name/im/immersed/package.nix
index 874cac3bf5d6..ece3cb1dbce3 100644
--- a/pkgs/by-name/im/immersed/package.nix
+++ b/pkgs/by-name/im/immersed/package.nix
@@ -5,7 +5,7 @@
 , stdenv
 }:
 let
-  pname = "immersed-vr";
+  pname = "immersed";
   version = "10.5.0";
 
   sources = rec {
