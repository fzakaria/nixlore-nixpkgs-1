From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctune: fix homepage typo
Date: Wed, 29 Jan 2025 23:04:00 +0000
Message-ID: <377839.patch.95ffdaab6c30@nixpkgs.nixlore.dev>
In-Reply-To: <377839@nixpkgs.nixlore.dev>
References: <377839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377839/commits/95ffdaab6c30a1b4c472b7a62729ad47464136fe
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctune/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ct/ctune/package.nix b/pkgs/by-name/ct/ctune/package.nix
index 50e91ae94b51..4c128cbe7c52 100644
--- a/pkgs/by-name/ct/ctune/package.nix
+++ b/pkgs/by-name/ct/ctune/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "A nice terminal nCurses (tui) internet radio player for Linux, browse and search from api.radio-browser.info";
-    homepage = " https://github.com/An7ar35/ctune";
+    homepage = "https://github.com/An7ar35/ctune";
     changelog = "https://github.com/An7ar35/ctune/blob/master/CHANGELOG.md";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ theobori ];
