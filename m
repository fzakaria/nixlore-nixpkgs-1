From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] element-desktop: use electron_34, follow upstream
Date: Tue, 11 Feb 2025 15:28:32 +0000
Message-ID: <381196.patch.2144da32f61a@nixpkgs.nixlore.dev>
In-Reply-To: <381196@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196/commits/2144da32f61a0cfc10e70ced6e8b973701f4d143
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version bump, released in v1.11.92

https://github.com/element-hq/element-desktop/commit/9ce980d2006e26f32300acdd78d1bac497a87e73
---
 pkgs/by-name/el/element-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 6e47fe087994..23b859ec98c2 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -8,7 +8,7 @@
   nodejs,
   fetchYarnDeps,
   jq,
-  electron_33,
+  electron_34,
   element-web,
   sqlcipher,
   callPackage,
@@ -22,7 +22,7 @@ let
   pinData = import ./element-desktop-pin.nix;
   inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
   executableName = "element-desktop";
-  electron = electron_33;
+  electron = electron_34;
   keytar = callPackage ./keytar {
     inherit electron;
   };
