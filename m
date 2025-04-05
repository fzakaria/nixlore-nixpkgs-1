From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlroots: drop ffmpeg, libpng dependencies
Date: Sat, 05 Apr 2025 15:27:52 +0000
Message-ID: <396366.patch.ebe4981e6d49@nixpkgs.nixlore.dev>
In-Reply-To: <396366@nixpkgs.nixlore.dev>
References: <396366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396366/commits/ebe4981e6d4906ac3c82850051d7359d1bd19d54
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were removed from the official CI over a year ago [1] and even
before that they were only present for the examples.

[1]: https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_requests/4490
---
 pkgs/development/libraries/wlroots/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 4855e6a4b220..a42a60d002a3 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -15,8 +15,6 @@
   libcap,
   libgbm,
   xorg,
-  libpng,
-  ffmpeg,
   hwdata,
   seatd,
   vulkan-loader,
@@ -77,13 +75,11 @@ let
 
       buildInputs =
         [
-          ffmpeg
           libliftoff
           libdisplay-info
           libGL
           libcap
           libinput
-          libpng
           libxkbcommon
           libgbm
           pixman
