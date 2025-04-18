From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-search-tv: update description
Date: Fri, 18 Apr 2025 12:14:52 +0000
Message-ID: <399725.patch.408e862e7052@nixpkgs.nixlore.dev>
In-Reply-To: <399725@nixpkgs.nixlore.dev>
References: <399725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399725/commits/408e862e70522eb53d63a9a4e2c280509bf6a042
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-search-tv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-search-tv/package.nix b/pkgs/by-name/ni/nix-search-tv/package.nix
index 12e2fafd6431..67b9f404a47e 100644
--- a/pkgs/by-name/ni/nix-search-tv/package.nix
+++ b/pkgs/by-name/ni/nix-search-tv/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
-    description = "Nixpkgs channel for television";
+    description = "Fuzzy search for Nix packages";
     homepage = "https://github.com/3timeslazy/nix-search-tv";
     changelog = "https://github.com/3timeslazy/nix-search-tv/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
