From: "Nydragon" <contact@ccnlc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-obsidian: 0.1.0 -> 0.1.5
Date: Sat, 01 Jun 2024 16:10:45 +0000
Message-ID: <316459.patch.96be89a314cf@nixpkgs.nixlore.dev>
In-Reply-To: <316459@nixpkgs.nixlore.dev>
References: <316459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316459/commits/96be89a314cf458dc8d4c8e9cbf9677df8223d1f
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update rofi-obsidian to the latest version
---
 pkgs/by-name/ro/rofi-obsidian/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-obsidian/package.nix b/pkgs/by-name/ro/rofi-obsidian/package.nix
index 5ab8d19be5f6..ba5da2770749 100644
--- a/pkgs/by-name/ro/rofi-obsidian/package.nix
+++ b/pkgs/by-name/ro/rofi-obsidian/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "rofi-obsidian";
-  version = "0.1.0";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "Nydragon";
     repo = "rofi-obsidian";
-    rev = "c8f34e424a59b8a15bc77152462d59cfff7fc20e";
-    hash = "sha256-t/neFiLdrA37jknLEsHmWhCug5BS40HgQpQ5a1svtQw=";
+    rev = "0.1.5";
+    hash = "sha256-EQ7OGW5FTgfuJ/xJzOhl1eb3XNORUfs0efP17A6yp7g=";
   };
 
-  cargoHash = "sha256-Eikzn7ZMsrujBdzmsiHGSYAJ+kGBgQAaiVJzixHknWM=";
+  cargoHash = "sha256-hAiBSAvnMRchH49bku2oPhoCK3+bcWiZW4YbcMuAiqU=";
 
   meta = {
     description = "Launch your Obsidian vaults from the comfort of rofi";
