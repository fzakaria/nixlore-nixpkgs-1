From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimblast: 0.1-unstable-2026-10-22 -> 0.1-unstable-2026-12-03
Date: Sat, 12 Dec 2026 05:41:05 +0000
Message-ID: <601171.patch.aa34804b5375@nixpkgs.nixlore.dev>
In-Reply-To: <601171@nixpkgs.nixlore.dev>
References: <601171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601171/commits/aa34804b5375f48712649dc8a319b7ad4dc06007
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimblast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
index c6c204a7d50d..96796cf0dea2 100644
--- a/pkgs/by-name/gr/grimblast/package.nix
+++ b/pkgs/by-name/gr/grimblast/package.nix
@@ -20,13 +20,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grimblast";
-  version = "0.1-unstable-2026-10-22";
+  version = "0.1-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "contrib";
-    rev = "a54daf843dcdf6f5ff86996ab011de6e86a1bd7c";
-    hash = "sha256-eiWcuJH3ft0epDVue6pkxsY6ekBa/s7Rwx+yI1g0VVQ=";
+    rev = "5b72d61f3fdfd350cb5719df56f6707d8746155a";
+    hash = "sha256-oVQgqdfKO/zZCqeLk5aGFuzuUvshMebf2V1Am0+wX4c=";
   };
 
   strictDeps = true;
