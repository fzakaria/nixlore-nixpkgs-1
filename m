From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aerospace: 0.14.2-Beta -> 0.15.2-Beta
Date: Sat, 19 Oct 2024 14:45:24 +0000
Message-ID: <349798.patch.295c8ad2cab8@nixpkgs.nixlore.dev>
In-Reply-To: <349798@nixpkgs.nixlore.dev>
References: <349798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349798/commits/295c8ad2cab8e92c648de1a071f1006dfc6fe6e0
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index f62116273a63..07a9ab77b571 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.14.2-Beta";
+  version = "0.15.2-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
