From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpv-image-viewer.equalizer: 0-unstable-2023-03-03 -> 0-unstable-2024-11-23
Date: Sat, 30 Nov 2024 01:38:54 +0000
Message-ID: <360276.patch.f96263643968@nixpkgs.nixlore.dev>
In-Reply-To: <360276@nixpkgs.nixlore.dev>
References: <360276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360276/commits/f962636439680f403ef87dbcb1fb5bca8a3443be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix b/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
index f00f0cbd9ba4..9527ed2c651f 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
@@ -10,12 +10,12 @@ let
     let
       self = {
         inherit pname;
-        version = "0-unstable-2023-03-03";
+        version = "0-unstable-2024-11-23";
         src = fetchFromGitHub {
           owner = "occivink";
           repo = "mpv-image-viewer";
-          rev = "efc82147cba4809f22e9afae6ed7a41ad9794ffd";
-          hash = "sha256-H7uBwrIb5uNEr3m+rHED/hO2CHypGu7hbcRpC30am2Q=";
+          rev = "128b498e3e57a14deea5ca9bbf662f8c1ca79e8d";
+          hash = "sha256-VwIL1529CW9MLK4N9jHHddSSZD5RsJ5bWGWqGJ751C0=";
         };
 
         sourceRoot = "source/scripts";
