From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-fcitx5: 0-unstable-2024-09-01 -> 0-unstable-2025-03-22
Date: Sat, 29 Mar 2025 16:27:58 +0000
Message-ID: <394364.patch.604c9baf4f9f@nixpkgs.nixlore.dev>
In-Reply-To: <394364@nixpkgs.nixlore.dev>
References: <394364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394364/commits/604c9baf4f9fdbc02e45f5060b5249bc2d1127ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-fcitx5/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
index bcdff788b103..d062438f5e48 100644
--- a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
+++ b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "catppuccin-fcitx5";
-  version = "0-unstable-2024-09-01";
+  version = "0-unstable-2025-03-22";
 
   src = fetchFromGitHub {
     owner = "catppuccin";
     repo = "fcitx5";
-    rev = "3471b918d4b5aab2d3c3dd9f2c3b9c18fb470e8e";
-    hash = "sha256-1IqFVTEY6z8yNjpi5C+wahMN1kpt0OJATy5echjPXmc=";
+    rev = "383c27ac46cbb55aa5f58acbd32841c1ed3a78a0";
+    hash = "sha256-n83f9ge4UhBFlgCPRCXygcVJiDp7st48lAJHTm1ohR4=";
   };
 
   dontConfigure = true;
