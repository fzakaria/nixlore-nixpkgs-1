From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] aliases: manual cleanup of wx{GTK30,mac} that depended on wxGTK30 which was already a throw
Date: Mon, 21 Oct 2024 17:34:03 +0000
Message-ID: <350291.patch.e54755412213@nixpkgs.nixlore.dev>
In-Reply-To: <350291@nixpkgs.nixlore.dev>
References: <350291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350291/commits/e547554122130faee45b4c9aa5def4a8c677f72d
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9630bb0f78ec..2014b9ce30fc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1229,9 +1229,6 @@ mapAliases {
   wmii_hg = wmii;
   wrapGAppsHook = wrapGAppsHook3; # Added 2024-03-26
   write_stylus = styluslabs-write-bin; # Added 2024-10-09
-  wxGTK30-gtk2 = wxGTK30; # Added 2022-12-03
-  wxGTK30-gtk3 = wxGTK30; # Added 2022-12-03
-  wxmac = wxGTK30; # Added 2023-03-22
 
   ### X ###
 
