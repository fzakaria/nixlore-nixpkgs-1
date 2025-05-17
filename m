From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlisp: set meta.platforms to lib.platforms.all
Date: Sat, 17 May 2025 15:36:04 +0000
Message-ID: <408024.patch.6b573473413b@nixpkgs.nixlore.dev>
In-Reply-To: <408024@nixpkgs.nixlore.dev>
References: <408024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408024/commits/6b573473413b9b192fee4640d3935c8326330e91
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newlisp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
index c38df75a3e25..a1d4f0682593 100644
--- a/pkgs/by-name/ne/newlisp/package.nix
+++ b/pkgs/by-name/ne/newlisp/package.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ rc-zb ];
     mainProgram = "newlisp";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
   };
 })
