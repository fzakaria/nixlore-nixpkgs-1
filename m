From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] hostname-debian: set main program
Date: Fri, 04 Jul 2025 04:59:22 +0000
Message-ID: <422282.patch.387e804c99d5@nixpkgs.nixlore.dev>
In-Reply-To: <422282@nixpkgs.nixlore.dev>
References: <422282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422282/commits/387e804c99d576911dcb0c9a02ad0eeb6cb7966d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hostname-debian/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ho/hostname-debian/package.nix b/pkgs/by-name/ho/hostname-debian/package.nix
index ca2c7866ef4b..143a25339731 100644
--- a/pkgs/by-name/ho/hostname-debian/package.nix
+++ b/pkgs/by-name/ho/hostname-debian/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://tracker.debian.org/pkg/hostname";
     license = licenses.gpl2Plus;
+    mainProgram = "hostname";
     maintainers = with maintainers; [ posch ];
     platforms = platforms.gnu;
   };
