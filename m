From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vecx: 0-unstable-2024-10-21 -> 0-unstable-2025-04-12
Date: Thu, 17 Apr 2025 21:32:09 +0000
Message-ID: <399598.patch.ac32f28f8996@nixpkgs.nixlore.dev>
In-Reply-To: <399598@nixpkgs.nixlore.dev>
References: <399598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399598/commits/ac32f28f899642f540318419df9ab7661b569062
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/vecx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/vecx.nix b/pkgs/applications/emulators/libretro/cores/vecx.nix
index e8a21deae253..b33822d8c9ce 100644
--- a/pkgs/applications/emulators/libretro/cores/vecx.nix
+++ b/pkgs/applications/emulators/libretro/cores/vecx.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "vecx";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2025-04-12";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-vecx";
-    rev = "a103a212ca8644fcb5d76eac7cdec77223c4fb02";
-    hash = "sha256-veCGW5mbR1V7cCzZ4BzDSdPZDycw4WNveie/DDVAzw8=";
+    rev = "841229a6a81a0461d08af6488f252dcec5266c6a";
+    hash = "sha256-bWhXXJCf/ax7n/sOfXibGvcFnCnmULcALoBR1uyIN+I=";
   };
 
   extraBuildInputs = [
