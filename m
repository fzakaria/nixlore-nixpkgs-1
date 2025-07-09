From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perses: fix platform
Date: Wed, 09 Jul 2025 15:09:23 +0000
Message-ID: <423807.patch.19e553189165@nixpkgs.nixlore.dev>
In-Reply-To: <423807@nixpkgs.nixlore.dev>
References: <423807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423807/commits/19e553189165650bc2263ff856ad3db785e81eb1
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perses/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pe/perses/package.nix b/pkgs/by-name/pe/perses/package.nix
index 969f6fc6a2fd..b731c5f5043a 100644
--- a/pkgs/by-name/pe/perses/package.nix
+++ b/pkgs/by-name/pe/perses/package.nix
@@ -118,7 +118,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/perses/perses/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fooker ];
-    platforms = lib.platforms.unix;
     mainProgram = "perses";
   };
 })
