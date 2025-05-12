From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.eisa01.smartskip: 0-unstable-2025-05-08 -> 25-09-2023-unstable-2025-05-11
Date: Mon, 12 May 2025 04:48:28 +0000
Message-ID: <406350.patch.8ecb31a451b7@nixpkgs.nixlore.dev>
In-Reply-To: <406350@nixpkgs.nixlore.dev>
References: <406350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406350/commits/8ecb31a451b7bec2b4b06025abc117128efc0bfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index 508b1fdf64e4..438340739b2c 100644
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ b/pkgs/applications/video/mpv/scripts/eisa01.nix
@@ -12,13 +12,13 @@ let
     let
       self = {
         inherit pname;
-        version = "0-unstable-2025-05-08";
+        version = "25-09-2023-unstable-2025-05-11";
 
         src = fetchFromGitHub {
           owner = "Eisa01";
           repo = "mpv-scripts";
-          rev = "4701419f9b9063a5425f3942ec62cc029599430d";
-          hash = "sha256-QXpuqViVXIGCDbX0OVjDW7E67odZTMbk1iXfz7bBasU=";
+          rev = "082797789eabc68fbe71de2cd0eee46a6b073503";
+          hash = "sha256-v/T4p8hflUGbEquofmYJERkN9rAtLzJBSOCcVculah8=";
           # avoid downloading screenshots and videos
           sparseCheckout = [
             "scripts/"
