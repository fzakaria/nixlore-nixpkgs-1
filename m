From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dpp: enable on unix
Date: Fri, 21 Mar 2025 01:31:40 +0000
Message-ID: <391712.patch.67cfd1ae2be4@nixpkgs.nixlore.dev>
In-Reply-To: <391712@nixpkgs.nixlore.dev>
References: <391712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391712/commits/67cfd1ae2be4f467e77113205f28641897ce6e5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
index f23586466f76..888b6e5bbd5e 100644
--- a/pkgs/by-name/dp/dpp/package.nix
+++ b/pkgs/by-name/dp/dpp/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/brainboxdotcc/DPP/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ xbz ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
