From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] wtf: init at 0.5.7
Date: Thu, 15 May 2025 12:24:50 +0000
Message-ID: <407342.patch.64b81fdebfa8@nixpkgs.nixlore.dev>
In-Reply-To: <407342@nixpkgs.nixlore.dev>
References: <407342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407342/commits/64b81fdebfa80e597f6d5d6df56de7705ba811ce
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wt/wtf/package.nix b/pkgs/by-name/wt/wtf/package.nix
index 18554c46e9f7..d21063247072 100644
--- a/pkgs/by-name/wt/wtf/package.nix
+++ b/pkgs/by-name/wt/wtf/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/0vercl0k/wtf";
     changelog = "https://github.com/0vercl0k/wtf/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    platforms = lib.platforms.all;
+    platforms = with lib.platforms; [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ mikehorn ];
     mainProgram = "wtf";
   };
