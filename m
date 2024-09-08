From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] guile_1_8_8: set strictDeps as true
Date: Sun, 08 Sep 2024 22:57:16 +0000
Message-ID: <340618.patch.c4c7de7233d6@nixpkgs.nixlore.dev>
In-Reply-To: <340618@nixpkgs.nixlore.dev>
References: <340618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340618/commits/c4c7de7233d6a4557b25d568739807e4e33ec61c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile_1_8_8/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gu/guile_1_8_8/package.nix b/pkgs/by-name/gu/guile_1_8_8/package.nix
index 86787e6319ed..7c27c8e314c3 100644
--- a/pkgs/by-name/gu/guile_1_8_8/package.nix
+++ b/pkgs/by-name/gu/guile_1_8_8/package.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   setOutputFlags = false; # $dev gets into $lib otherwise
 
+  strictDeps = true;
+
   setupHook = ./setup-hook.sh;
 
   passthru = {
