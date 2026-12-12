From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2026-11-30 -> 0-unstable-2026-12-11
Date: Sat, 12 Dec 2026 09:08:41 +0000
Message-ID: <601207.patch.74a6786fba49@nixpkgs.nixlore.dev>
In-Reply-To: <601207@nixpkgs.nixlore.dev>
References: <601207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601207/commits/74a6786fba499bd6adbc244fe75c239ff270caf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
index 13e42434fc36..0cadd4ed7821 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "20acf9f515c7e3f6efa48c10b5dd5b180db709af";
-    hash = "sha256-XLtRSGqkHddIA5hPeOGbeBtGW+wqpnTLyypUon0pbQc=";
+    rev = "9ca62cec02f6b9a59213bfb510ab42951c1d27a3";
+    hash = "sha256-5jLHG5EBTW21b5vK0Q+NwKyXLIXS09OyfvJ8C2b/CeI=";
   };
 
   makefile = "Makefile";
