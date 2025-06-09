From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cie-middleware-linux: try re-enabling darwin
Date: Mon, 09 Jun 2025 12:32:00 +0000
Message-ID: <415297.patch.aa67dc920397@nixpkgs.nixlore.dev>
In-Reply-To: <415297@nixpkgs.nixlore.dev>
References: <415297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415297/commits/aa67dc9203970fa97dbae177bbabfb98adda1f39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c712a2d78cfaf8259fb41bff6015bc80c9423467)
---
 pkgs/by-name/ci/cie-middleware-linux/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ci/cie-middleware-linux/package.nix b/pkgs/by-name/ci/cie-middleware-linux/package.nix
index ba54e6231fa0..0495b82c0693 100644
--- a/pkgs/by-name/ci/cie-middleware-linux/package.nix
+++ b/pkgs/by-name/ci/cie-middleware-linux/package.nix
@@ -145,8 +145,6 @@ stdenv.mkDerivation {
     '';
     license = licenses.bsd3;
     platforms = platforms.unix;
-    # Note: fails due to a lot of broken type conversions
-    badPlatforms = platforms.darwin;
     maintainers = with maintainers; [ rnhmjoj ];
   };
 }
