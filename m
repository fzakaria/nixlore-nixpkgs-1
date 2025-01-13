From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wipe: Set platform to Unix
Date: Mon, 13 Jan 2025 13:01:33 +0000
Message-ID: <373438.patch.16238201caa1@nixpkgs.nixlore.dev>
In-Reply-To: <373438@nixpkgs.nixlore.dev>
References: <373438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373438/commits/16238201caa1cb65e68f3dd7bfb0ec1f7152bf9c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wipe/package.nix b/pkgs/by-name/wi/wipe/package.nix
index c707e5c022ac..117a32fec6bb 100644
--- a/pkgs/by-name/wi/wipe/package.nix
+++ b/pkgs/by-name/wi/wipe/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     description = "Secure file wiping utility";
     homepage = "https://wipe.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.abbradar ];
     mainProgram = "wipe";
   };
