From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.citra: 0-unstable-2025-05-17 -> 0-unstable-2025-06-22
Date: Tue, 24 Jun 2025 22:33:41 +0000
Message-ID: <419709.patch.ab839d685a1f@nixpkgs.nixlore.dev>
In-Reply-To: <419709@nixpkgs.nixlore.dev>
References: <419709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419709/commits/ab839d685a1f69a8e80b7e0cbd41781f05300932
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/citra.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/citra.nix b/pkgs/applications/emulators/libretro/cores/citra.nix
index 45356270486a..0ea38a2711d4 100644
--- a/pkgs/applications/emulators/libretro/cores/citra.nix
+++ b/pkgs/applications/emulators/libretro/cores/citra.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "citra";
-  version = "0-unstable-2025-05-17";
+  version = "0-unstable-2025-06-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "citra";
-    rev = "8e634afee9e870620b40efedaef77478cd1f3c99";
-    hash = "sha256-pf0fgamSg2OHxvft36+Y4wPF9hjyZOQXEtMWs0dkNRM=";
+    rev = "176214934cd46d6e072adcbda5f676bc4ca3162e";
+    hash = "sha256-cdBR64OBOGMy0ROR89mbKXC0xk+QkBHUKEkIn2czGiQ=";
     fetchSubmodules = true;
   };
 
