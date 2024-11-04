From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cctools: set Darwin team as maintainers
Date: Mon, 04 Nov 2024 20:50:18 +0000
Message-ID: <353710.patch.02f20000a25f@nixpkgs.nixlore.dev>
In-Reply-To: <353710@nixpkgs.nixlore.dev>
References: <353710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353710/commits/02f20000a25fd19ddf49c0915496285d44cd5dc5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a critical part of the Darwin build infrastructure.
---
 pkgs/by-name/cc/cctools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cctools/package.nix b/pkgs/by-name/cc/cctools/package.nix
index 56eb8b158be8..0368a3c4a985 100644
--- a/pkgs/by-name/cc/cctools/package.nix
+++ b/pkgs/by-name/cc/cctools/package.nix
@@ -170,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
       apple-psl20
       gpl2 # GNU as
     ];
-    maintainers = with lib.maintainers; [ reckenrode ];
+    maintainers = lib.teams.darwin.members;
     platforms = lib.platforms.darwin;
   };
 })
