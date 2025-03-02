From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] offpunk: Remove platform restriction
Date: Sun, 02 Mar 2025 16:41:42 +0000
Message-ID: <386422.patch.d034ac5d2a30@nixpkgs.nixlore.dev>
In-Reply-To: <386422@nixpkgs.nixlore.dev>
References: <386422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386422/commits/d034ac5d2a30d2239915301b1e0d18b29d82e890
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

offpunk builds fine on darwin as well.
---
 pkgs/by-name/of/offpunk/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/of/offpunk/package.nix b/pkgs/by-name/of/offpunk/package.nix
index d1c29a1be048..332f234839dd 100644
--- a/pkgs/by-name/of/offpunk/package.nix
+++ b/pkgs/by-name/of/offpunk/package.nix
@@ -62,6 +62,5 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.agpl3Plus;
     mainProgram = "offpunk";
     maintainers = with lib.maintainers; [ DamienCassou ];
-    platforms = lib.platforms.linux;
   };
 }
