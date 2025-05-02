From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jet-pilot: 1.31.1 -> 1.35.0
Date: Fri, 02 May 2025 22:30:43 +0000
Message-ID: <403765.patch.7d05058ea2fa@nixpkgs.nixlore.dev>
In-Reply-To: <403765@nixpkgs.nixlore.dev>
References: <403765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403765/commits/7d05058ea2fa9e66b82b961e1b5c67bc4ae7165a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/unxsist/jet-pilot/compare/v1.31.1...v1.35.0

Changelog: https://github.com/unxsist/jet-pilot/releases
---
 pkgs/by-name/je/jet-pilot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jet-pilot/package.nix b/pkgs/by-name/je/jet-pilot/package.nix
index 2798f4aed6c9..fd467b654bf5 100644
--- a/pkgs/by-name/je/jet-pilot/package.nix
+++ b/pkgs/by-name/je/jet-pilot/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "jet-pilot";
-  version = "1.31.1";
+  version = "1.35.0";
 
   src = fetchurl {
-    url = "https://github.com/unxsist/jet-pilot/releases/download/v${version}/jet-pilot_${version}_amd64.AppImage";
-    hash = "sha256-FKrqWhFX6we+NRIO7wcqkjlDj7oy0zrIhAXTOAoYxNw=";
+    url = "https://github.com/unxsist/jet-pilot/releases/download/v${version}/JET.Pilot_${version}_amd64.AppImage";
+    hash = "sha256-W1VRV29ZV8nD3wAcSNAsWguN8s+zio0lsVaZwAnCOwE=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
