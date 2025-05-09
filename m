From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.eisa01.smartskip: 0-unstable-2023-11-25 -> 0-unstable-2025-05-08
Date: Fri, 09 May 2025 01:55:31 +0000
Message-ID: <405444.patch.0b71121276b2@nixpkgs.nixlore.dev>
In-Reply-To: <405444@nixpkgs.nixlore.dev>
References: <405444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405444/commits/0b71121276b24516127bcd2877eb4eb217a49918
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Eisa01/mpv-scripts/compare/48d68283cea47ff8e904decc9003b3abc3e2123e..4701419f9b9063a5425f3942ec62cc029599430d
---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index e09e350ac38a..508b1fdf64e4 100644
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ b/pkgs/applications/video/mpv/scripts/eisa01.nix
@@ -12,13 +12,13 @@ let
     let
       self = {
         inherit pname;
-        version = "0-unstable-2023-11-25";
+        version = "0-unstable-2025-05-08";
 
         src = fetchFromGitHub {
           owner = "Eisa01";
           repo = "mpv-scripts";
-          rev = "48d68283cea47ff8e904decc9003b3abc3e2123e";
-          hash = "sha256-edJfotlC5T8asqPIygR67BEWjP4i54Wx54StLfjpc48=";
+          rev = "4701419f9b9063a5425f3942ec62cc029599430d";
+          hash = "sha256-QXpuqViVXIGCDbX0OVjDW7E67odZTMbk1iXfz7bBasU=";
           # avoid downloading screenshots and videos
           sparseCheckout = [
             "scripts/"
