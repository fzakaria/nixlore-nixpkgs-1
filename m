From: "Yugen" <134605846+i01011001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update default.nix
Date: Sat, 21 Sep 2024 08:10:04 +0000
Message-ID: <343451.patch.b7e0bb5e0255@nixpkgs.nixlore.dev>
In-Reply-To: <343451@nixpkgs.nixlore.dev>
References: <343451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343451/commits/b7e0bb5e025559b0bece68e21d9d5a2ca30383d8
X-GitHub-Login: i01011001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libunistring091/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libunistring091/default.nix b/pkgs/development/libraries/libunistring091/default.nix
index eb6dc35309c2..a01e3e3bcaa9 100644
--- a/pkgs/development/libraries/libunistring091/default.nix
+++ b/pkgs/development/libraries/libunistring091/default.nix
@@ -4,7 +4,7 @@
   stdenv,
   libiconv,
   updateAutotoolsGnuConfigScriptsHook,
-  darwin
+  darwin,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
