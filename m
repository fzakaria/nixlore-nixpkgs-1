From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.manga-reader: 0-unstable-2025-04-16 -> 0-unstable-2025-05-01
Date: Sat, 26 Apr 2025 13:22:31 +0000
Message-ID: <402025.patch.3bb8c5d8ec9c@nixpkgs.nixlore.dev>
In-Reply-To: <402025@nixpkgs.nixlore.dev>
References: <402025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402025/commits/3bb8c5d8ec9c740959d5640d84be2b5710cad00c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/manga-reader.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/manga-reader.nix b/pkgs/applications/video/mpv/scripts/manga-reader.nix
index 078dbee89617..fa0288f7a1fb 100644
--- a/pkgs/applications/video/mpv/scripts/manga-reader.nix
+++ b/pkgs/applications/video/mpv/scripts/manga-reader.nix
@@ -8,12 +8,12 @@
 buildLua {
   pname = "manga-reader";
 
-  version = "0-unstable-2025-04-16";
+  version = "0-unstable-2025-05-01";
   src = fetchFromGitHub {
     owner = "Dudemanguy";
     repo = "mpv-manga-reader";
-    rev = "41c4be078fe6250b87eea21545c74d649719f8e4";
-    hash = "sha256-uUaKqPtONuoRuVqtP0FwcUdhG2WlPRfizuZIzDPPjac=";
+    rev = "01312a1bf84ff2de48483760b7c9d638ebe08e20";
+    hash = "sha256-j2uLB2pZiCKvMJBebXoXom9J5jJYMCA2Gz0QUI2yCQQ=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
