From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-iodine: fix cross builds
Date: Sun, 15 Dec 2024 10:14:15 +0000
Message-ID: <365330.patch.4e55aa19b9a5@nixpkgs.nixlore.dev>
In-Reply-To: <365330@nixpkgs.nixlore.dev>
References: <365330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365330/commits/4e55aa19b9a56ed708a8e1ff8cdbb1b3059dfe24
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-iodine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/networkmanager-iodine/package.nix b/pkgs/by-name/ne/networkmanager-iodine/package.nix
index c1fea9dcb77d..27cd9fe117ad 100644
--- a/pkgs/by-name/ne/networkmanager-iodine/package.nix
+++ b/pkgs/by-name/ne/networkmanager-iodine/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation {
     intltool
     autoreconfHook
     pkg-config
+    glib
   ];
 
   buildInputs =
