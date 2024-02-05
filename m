From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpvc: remove neeasade as maintainer
Date: Mon, 05 Feb 2024 23:36:01 +0000
Message-ID: <286590.patch.96981e3429a2@nixpkgs.nixlore.dev>
In-Reply-To: <286590@nixpkgs.nixlore.dev>
References: <286590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286590/commits/96981e3429a25c8cb38496952b2854471db0d11a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No activity since 2023-07-20.
---
 pkgs/by-name/mp/mpvc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpvc/package.nix b/pkgs/by-name/mp/mpvc/package.nix
index 2bb7039f5ee1..90b5c1d4b5eb 100644
--- a/pkgs/by-name/mp/mpvc/package.nix
+++ b/pkgs/by-name/mp/mpvc/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Mpc-like control interface for mpv";
     license = lib.licenses.mit;
     mainProgram = "mpvc";
-    maintainers = with lib.maintainers; [ AndersonTorres neeasade ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.linux;
   };
 })
