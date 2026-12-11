From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.parallel-n64: 0-unstable-2026-12-01 -> 0-unstable-2026-12-10
Date: Fri, 11 Dec 2026 17:45:40 +0000
Message-ID: <600932.patch.50b2bf1d99c4@nixpkgs.nixlore.dev>
In-Reply-To: <600932@nixpkgs.nixlore.dev>
References: <600932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600932/commits/50b2bf1d99c48f58da408dc589bcff08bb38c079
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
index 347dfd0bb73c..7d266cf1bdc4 100644
--- a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
@@ -10,13 +10,13 @@
 }:
 mkLibretroCore {
   core = "parallel-n64";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "parallel-n64";
-    rev = "20a758a54a8db23fa4f2012be84964cc63cbcd6d";
-    hash = "sha256-fiYKuIghP8dNgx6h01zQvpC1pEAHOuXTVbt9NaUnTz4=";
+    rev = "df52ac47ba39cc9708ce493cd046950d8a51c886";
+    hash = "sha256-Z/2hsD1NbUihPWCdfRbrKp4n2Karuppkviz8fvsu8cY=";
   };
 
   extraNativeBuildInputs = lib.optionals stdenv.hostPlatform.isx86 [ nasm ];
