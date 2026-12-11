From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] innoextract: adopt
Date: Fri, 11 Dec 2026 17:03:04 +0000
Message-ID: <600909.patch.32af30e3a705@nixpkgs.nixlore.dev>
In-Reply-To: <600909@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909/commits/32af30e3a705f3c0f81d1dbf7e23a2aae24a5e25
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/innoextract/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index 38401004466c..bf879d2491ed 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/crazy-max/innoextract";
     changelog = "https://github.com/crazy-max/innoextract/blob/${finalAttrs.src.tag}/CHANGELOG";
     license = lib.licenses.zlib;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ keenanweaver ];
     platforms = lib.platforms.unix;
     mainProgram = "innoextract";
   };
