From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.evafast: 0-unstable-2024-02-09 -> 0-unstable-2022-09-11
Date: Mon, 06 May 2024 00:33:19 +0000
Message-ID: <309410.patch.a8323552dee6@nixpkgs.nixlore.dev>
In-Reply-To: <309410@nixpkgs.nixlore.dev>
References: <309410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309410/commits/a8323552dee6d3fe6ac7cc3e88b558b61b459c52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/evafast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/evafast.nix b/pkgs/applications/video/mpv/scripts/evafast.nix
index 8ba1109ff2d5..506f9d2b28e3 100644
--- a/pkgs/applications/video/mpv/scripts/evafast.nix
+++ b/pkgs/applications/video/mpv/scripts/evafast.nix
@@ -7,13 +7,13 @@
 
 buildLua {
   pname = "evafast";
-  version = "0-unstable-2024-02-09";
+  version = "0-unstable-2022-09-11";
 
   src = fetchFromGitHub {
     owner = "po5";
     repo = "evafast";
-    rev = "92af3e2e1c756ce83f9d0129c780caeef1131a0b";
-    hash = "sha256-BGWD2XwVu8zOSiDJ+9oWi8aPN2Wkw0Y0gF58X4f+tdI=";
+    rev = "f9ee7e41dedf0f65186900e0ccdd6ca6a8ced7ed";
+    hash = "sha256-+hJffVI0eu861N9f0Jg4B+53It0x31qOYVB1agMjFIw=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
