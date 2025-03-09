From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mpvScripts.mpv-osc-tethys: de-recursify
Date: Sun, 09 Mar 2025 17:15:57 +0000
Message-ID: <388475.patch.06eed8f55c36@nixpkgs.nixlore.dev>
In-Reply-To: <388475@nixpkgs.nixlore.dev>
References: <388475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388475/commits/06eed8f55c366e3a277cff61f28b0ebbac443c95
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix b/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix
index 6f0d6bddb4a4..2b9595ed35c9 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix
@@ -3,7 +3,7 @@
   buildLua,
   fetchFromGitHub,
 }:
-buildLua (finalAttrs: {
+buildLua {
   pname = "mpv-osc-tethys";
   version = "0-unstable-2024-08-19";
 
@@ -23,4 +23,4 @@ buildLua (finalAttrs: {
     license = lib.licenses.unfree; # no license specified
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
   };
-})
+}
