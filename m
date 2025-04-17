From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.manga-reader: 0-unstable-2025-02-16 -> 0-unstable-2025-04-16
Date: Thu, 17 Apr 2025 10:35:31 +0000
Message-ID: <399438.patch.8a991f1eb9ed@nixpkgs.nixlore.dev>
In-Reply-To: <399438@nixpkgs.nixlore.dev>
References: <399438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399438/commits/8a991f1eb9ed8b6d9310e6d286228a213622118c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/manga-reader.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/manga-reader.nix b/pkgs/applications/video/mpv/scripts/manga-reader.nix
index 77223d041c8a..078dbee89617 100644
--- a/pkgs/applications/video/mpv/scripts/manga-reader.nix
+++ b/pkgs/applications/video/mpv/scripts/manga-reader.nix
@@ -8,12 +8,12 @@
 buildLua {
   pname = "manga-reader";
 
-  version = "0-unstable-2025-02-16";
+  version = "0-unstable-2025-04-16";
   src = fetchFromGitHub {
     owner = "Dudemanguy";
     repo = "mpv-manga-reader";
-    rev = "68824666b669ec101835f6d7aa510896e82ec30f";
-    hash = "sha256-9PGJ2OrAcbJIBLI/XGT2HQpC3KuoYnn1ws9oB9AnHQA=";
+    rev = "41c4be078fe6250b87eea21545c74d649719f8e4";
+    hash = "sha256-uUaKqPtONuoRuVqtP0FwcUdhG2WlPRfizuZIzDPPjac=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
