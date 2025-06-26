From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dillo: add fgaz to maintainers
Date: Thu, 26 Jun 2025 17:11:25 +0000
Message-ID: <420285.patch.6d52dcb6611e@nixpkgs.nixlore.dev>
In-Reply-To: <420285@nixpkgs.nixlore.dev>
References: <420285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420285/commits/6d52dcb6611ebd8f155463661bcb8a11fa2cc3f2
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dillo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dillo/package.nix b/pkgs/by-name/di/dillo/package.nix
index e32387f02ca2..53b234f354ca 100644
--- a/pkgs/by-name/di/dillo/package.nix
+++ b/pkgs/by-name/di/dillo/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
       - Helps authors to comply with web standards by using the bug meter.
     '';
     mainProgram = "dillo";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ fgaz ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
   };
