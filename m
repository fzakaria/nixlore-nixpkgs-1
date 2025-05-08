From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-plugin-pijul: disown
Date: Thu, 08 May 2025 23:13:36 +0000
Message-ID: <405407.patch.a127b5d14a67@nixpkgs.nixlore.dev>
In-Reply-To: <405407@nixpkgs.nixlore.dev>
References: <405407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405407/commits/a127b5d14a6732f3f241fe7c549957468fd184bd
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-plugin-pijul/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-plugin-pijul/package.nix b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
index c39ef2281118..85ef2e67eea9 100644
--- a/pkgs/by-name/ni/nix-plugin-pijul/package.nix
+++ b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
@@ -89,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Plugin to add Pijul support to the Nix package manager";
     homepage = "https://nest.pijul.com/dblsaiko/nix-plugin-pijul";
     license = lib.licenses.lgpl3Plus;
-    maintainers = [ lib.maintainers.dblsaiko ];
     platforms = lib.platforms.unix;
   };
 })
