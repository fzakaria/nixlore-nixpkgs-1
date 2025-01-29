From: =?utf-8?q?R=C3=A9mi_Akirazar?= <randormi@devcpu.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vintagestory: add niraethm as maintainer
Date: Wed, 29 Jan 2025 21:09:29 +0000
Message-ID: <377822.patch.a6786b1e06ed@nixpkgs.nixlore.dev>
In-Reply-To: <377822@nixpkgs.nixlore.dev>
References: <377822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377822/commits/a6786b1e06edf3af40c644ece739eb760621086c
X-GitHub-Login: randormi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index b2700373da8a..ed2d596272d9 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -100,6 +100,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       artturin
       gigglesquid
+      niraethm
     ];
   };
 }
