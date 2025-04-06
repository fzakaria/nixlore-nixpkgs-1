From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] u-config: provide meta.mainProgram
Date: Sun, 06 Apr 2025 18:23:04 +0000
Message-ID: <396618.patch.c192f35111d3@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/c192f35111d383dd77cc88d516330c11c483c62c
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index 578c2990cda2..0bda7ba02ce4 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ sigmanificient ];
     platforms = lib.platforms.all;
+    mainProgram = "pkg-config";
   };
 })
