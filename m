From: "Commander" <45269106+Commander07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autosubsync-mpv: 0-unstable-2022-12-26 -> 0-unstable-2024-10-29
Date: Tue, 11 Feb 2025 18:23:57 +0000
Message-ID: <381240.patch.12ad7461c924@nixpkgs.nixlore.dev>
In-Reply-To: <381240@nixpkgs.nixlore.dev>
References: <381240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381240/commits/12ad7461c9241f095a4c225e9c39d5de010a0bfb
X-GitHub-Login: Commander07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version has added the `overwrite_old_sub` option. Default behavior remains unchanged.
---
 pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix b/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
index ac2876055890..59daec0aa67d 100644
--- a/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
+++ b/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
@@ -7,13 +7,13 @@
 
 buildLua {
   pname = "autosubsync-mpv";
-  version = "0-unstable-2022-12-26";
+  version = "0-unstable-2024-10-29";
 
   src = fetchFromGitHub {
     owner = "joaquintorres";
     repo = "autosubsync-mpv";
-    rev = "22cb928ecd94cc8cadaf8c354438123c43e0c70d";
-    sha256 = "sha256-XQPFC7l9MTZAW5FfULRQJfu/7FuGj9bbjQUZhNv0rlc=";
+    rev = "125ac13d1b84b3a64bb2e912225a8356c1c01364";
+    sha256 = "sha256-Xwu8WTB3p3YDTydfyidF/zpN6CyTQyZgQvGX/HAa9hw=";
   };
 
   # While nixpkgs only packages alass, we might as well make that the default
