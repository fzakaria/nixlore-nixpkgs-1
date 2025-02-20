From: "lain ping tool" <35755164+l1npengtul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove pulseaudio dependency
Date: Thu, 20 Feb 2025 23:08:58 +0000
Message-ID: <383776.patch.69c3800390e2@nixpkgs.nixlore.dev>
In-Reply-To: <383776@nixpkgs.nixlore.dev>
References: <383776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383776/commits/69c3800390e2b34aa511b556cdae6687badb7063
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index 65682dcf7f87..510c9b238c2e 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -20,7 +20,6 @@
   makeWrapper,
   pango,
   pipewire,
-  pulseaudio,
   vulkan-loader,
   wrapGAppsHook3,
   xcb-imdkit,
@@ -69,7 +68,6 @@ stdenv.mkDerivation rec {
     libxkbcommon
     pango
     pipewire
-    pulseaudio
     (lib.getLib stdenv.cc.cc)
     vulkan-loader
     xcb-imdkit
