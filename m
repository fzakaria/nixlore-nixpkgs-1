From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] element-desktop: use electron_34, follow upstream
Date: Thu, 20 Mar 2025 15:15:55 +0000
Message-ID: <391586.patch.3331b4035c3f@nixpkgs.nixlore.dev>
In-Reply-To: <391586@nixpkgs.nixlore.dev>
References: <391586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391586/commits/3331b4035c3fb75140e20379c2c84d5988e7df5b
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version bump, released in v1.11.92

https://github.com/element-hq/element-desktop/commit/9ce980d2006e26f32300acdd78d1bac497a87e73
(cherry picked from commit 80d1d97d263c098dd389a8acded435eaf72e520d)
---
 pkgs/by-name/el/element-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 36bf72726794..bfb65b7021ac 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -9,7 +9,7 @@
   nodejs,
   fetchYarnDeps,
   jq,
-  electron_33,
+  electron_34,
   element-web,
   sqlcipher,
   callPackage,
@@ -23,7 +23,7 @@ let
   pinData = import ./element-desktop-pin.nix;
   inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
   executableName = "element-desktop";
-  electron = electron_33;
+  electron = electron_34;
   keytar = callPackage ./keytar {
     inherit electron;
   };
