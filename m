From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae: 0-unstable-2026-11-09 -> 0-unstable-2026-12-02
Date: Sat, 12 Dec 2026 01:02:47 +0000
Message-ID: <601118.patch.39aaab72e113@nixpkgs.nixlore.dev>
In-Reply-To: <601118@nixpkgs.nixlore.dev>
References: <601118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601118/commits/39aaab72e113dbff77503efc4747eaf906316277
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/puae.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/puae.nix b/pkgs/by-name/li/libretroPackages/cores/puae.nix
index 6e6398dadb97..dcdd88e37afc 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "puae";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "d366f77c60e5a5f059f129cc3773d3048306083b";
-    hash = "sha256-jK39P8l927rEdSsLoYmKjhCRvUBXdj0vGKgWTW8xbCc=";
+    rev = "f239f06419b39829881cd3b4d4511ea4a54df4a3";
+    hash = "sha256-+hEo6B42Bdvx4+IPHdDXJanMMevdzkc9b/7m1J8wIVA=";
   };
 
   makefile = "Makefile";
