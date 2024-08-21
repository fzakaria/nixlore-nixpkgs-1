From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprlandPlugins.hyprspace: 0-unstable-2024-06-17 -> 0-unstable-2024-08-21
Date: Wed, 21 Aug 2024 18:11:18 +0000
Message-ID: <336376.patch.3e6912e83b67@nixpkgs.nixlore.dev>
In-Reply-To: <336376@nixpkgs.nixlore.dev>
References: <336376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336376/commits/3e6912e83b67184c824218899d59f3a8ef412849
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hyprspace.nix           | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
index 66d6fcd7506e..a084ddb4859c 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
@@ -1,26 +1,19 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   hyprland,
   mkHyprlandPlugin,
 }:
 
 mkHyprlandPlugin hyprland {
   pluginName = "hyprspace";
-  version = "0-unstable-2024-06-17";
+  version = "0-unstable-2024-08-21";
 
   src = fetchFromGitHub {
     owner = "KZDKM";
     repo = "hyprspace";
-    rev = "2f3edb68f47a8f5d99d10b322e9a85a285f53cc7";
-    hash = "sha256-iyj4D6c77uROAH9QdZjPd9SKnS/DuACMESqaEKnBgI8=";
-  };
-
-  # Fix build for Hyprland v0.41.2+
-  patches = fetchpatch {
-    url = "https://github.com/KZDKM/Hyprspace/commit/edad6cf735097b7cb4406d3fc8daddd09dfa458a.patch";
-    hash = "sha256-EVabjPymGAMPtC3Uf6lMJOInvccJhu4t09NXhXhq4RY=";
+    rev = "743ec37d02bb2b7261f28de16bf404cebfd96105";
+    hash = "sha256-w0j/3OeSrpx+S8if1M2ONBsZvJQ1hBQkdTQEiMCHy7o=";
   };
 
   dontUseCmakeConfigure = true;
