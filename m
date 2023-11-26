From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] mmdebstrap: update licenses
Date: Sun, 26 Nov 2023 10:24:14 +0000
Message-ID: <270095.patch.21cd10a24320@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/21cd10a243201ef3eab774b27e9230e5ee185fbe
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdebstrap/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/mm/mmdebstrap/package.nix b/pkgs/by-name/mm/mmdebstrap/package.nix
index 9acaafdbc2ce..35845f305853 100644
--- a/pkgs/by-name/mm/mmdebstrap/package.nix
+++ b/pkgs/by-name/mm/mmdebstrap/package.nix
@@ -114,11 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.mister-muffin.de/josch/mmdebstrap/src/tag/${finalAttrs.version}/CHANGELOG.md";
     description = "An alternative to debootstrap which uses apt internally";
     homepage = "https://gitlab.mister-muffin.de/josch/mmdebstrap";
-    # The source repo does not contain a LICENSE file.
-    # However, the author is part of the Debian team, and the MIT license is
-    # included in the Debian packaging repo for all source files:
-    # https://salsa.debian.org/debian/mmdebstrap/-/blob/master/debian/copyright
-    license = licenses.mit;
+    license = with lib.licenses; [ mit publicDomain ];
     maintainers = with maintainers; [ MakiseKurisu ];
     mainProgram = "mmdebstrap";
     platforms = platforms.linux;
