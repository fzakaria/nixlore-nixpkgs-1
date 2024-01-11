From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] iina: set meta.mainProgram
Date: Thu, 11 Jan 2024 15:13:25 +0000
Message-ID: <280297.patch.60f54bfb1e35@nixpkgs.nixlore.dev>
In-Reply-To: <280297@nixpkgs.nixlore.dev>
References: <280297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280297/commits/60f54bfb1e357c71620fda17c5f2f2e6c21aeb55
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iina/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index 59e10dccc750..c0adcd71822b 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     platforms = platforms.darwin;
     license = licenses.gpl3;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    mainProgram = "iina";
     maintainers = with maintainers; [ arkivm stepbrobd ];
   };
 }
