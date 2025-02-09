From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] rpcemu: remove AndersonTorres from maintainers
Date: Sun, 09 Feb 2025 23:40:37 +0000
Message-ID: <380760.patch.11522b177a61@nixpkgs.nixlore.dev>
In-Reply-To: <380760@nixpkgs.nixlore.dev>
References: <380760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380760/commits/11522b177a61766a40f967804120077e8366bd72
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcemu/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/rp/rpcemu/package.nix b/pkgs/by-name/rp/rpcemu/package.nix
index 648da19c8cef..e8ecc28e845d 100644
--- a/pkgs/by-name/rp/rpcemu/package.nix
+++ b/pkgs/by-name/rp/rpcemu/package.nix
@@ -59,9 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
       using them with RPCEmu.
     '';
     license = lib.licenses.gpl2Plus;
-    maintainers = builtins.attrValues {
-      inherit (lib.maintainers) AndersonTorres;
-    };
     platforms = lib.platforms.linux;
   };
 })
