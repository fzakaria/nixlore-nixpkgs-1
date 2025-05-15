From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] wtf: remove (#407342)
Date: Thu, 15 May 2025 12:24:45 +0000
Message-ID: <407342.patch.927adef36b67@nixpkgs.nixlore.dev>
In-Reply-To: <407342@nixpkgs.nixlore.dev>
References: <407342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407342/commits/927adef36b67ac38c1eda0b08fd4f90eb78cde61
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 304eac20d07d..c68c745f29f3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1976,7 +1976,6 @@ mapAliases {
   wmii_hg = wmii;
   wrapGAppsHook = wrapGAppsHook3; # Added 2024-03-26
   write_stylus = styluslabs-write-bin; # Added 2024-10-09
-  wtf = lib.warnOnInstantiate "'wtf' has been renamed to 'wtfutil'." wtfutil; # Added 2025-03-01
 
   ### X ###
 
