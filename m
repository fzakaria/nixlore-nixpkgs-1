From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpvScripts.videoclip: fixup formatting
Date: Wed, 22 Nov 2023 20:08:14 +0000
Message-ID: <269272.patch.a8e2eae54c71@nixpkgs.nixlore.dev>
In-Reply-To: <269272@nixpkgs.nixlore.dev>
References: <269272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269272/commits/a8e2eae54c716069f099f28b9550c0591a830e93
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/videoclip.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/videoclip.nix b/pkgs/applications/video/mpv/scripts/videoclip.nix
index 040ec81ba751..fff5b788b028 100644
--- a/pkgs/applications/video/mpv/scripts/videoclip.nix
+++ b/pkgs/applications/video/mpv/scripts/videoclip.nix
@@ -6,7 +6,6 @@
 , stdenv
 , buildLua
 , unstableGitUpdater
-,
 }:
 buildLua {
   pname = "videoclip";
