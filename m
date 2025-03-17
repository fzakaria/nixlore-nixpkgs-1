From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.videoclip: 0-unstable-2024-08-20 -> 0-unstable-2025-03-10
Date: Mon, 17 Mar 2025 03:12:25 +0000
Message-ID: <390563.patch.22d539280891@nixpkgs.nixlore.dev>
In-Reply-To: <390563@nixpkgs.nixlore.dev>
References: <390563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390563/commits/22d53928089156299d20eea3a270cdc6df2ac0fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/videoclip.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/videoclip.nix b/pkgs/applications/video/mpv/scripts/videoclip.nix
index 3a2ac5e4e992..ecfb427e2069 100644
--- a/pkgs/applications/video/mpv/scripts/videoclip.nix
+++ b/pkgs/applications/video/mpv/scripts/videoclip.nix
@@ -10,13 +10,13 @@
 }:
 buildLua {
   pname = "videoclip";
-  version = "0-unstable-2024-08-20";
+  version = "0-unstable-2025-03-10";
 
   src = fetchFromGitHub {
     owner = "Ajatt-Tools";
     repo = "videoclip";
-    rev = "249122d245bc5ec2a0687346af730b1cc2273b21";
-    hash = "sha256-VSMFddi8Lvmipo8Un79v+LXGNiKeaSxHQ44HddJgTkE=";
+    rev = "785eb86bc080c445e8feb947d7caa8f3a097bf2b";
+    hash = "sha256-oanc9MggMjVDrSW42XrQwwWw2YTrifiCVrg/r42oGx8=";
   };
 
   patchPhase =
