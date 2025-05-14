From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.eisa01.smartskip: 0-unstable-2025-05-08 -> 0-unstable-2025-05-14
Date: Wed, 14 May 2025 08:47:37 +0000
Message-ID: <406976.patch.69fd01a5079a@nixpkgs.nixlore.dev>
In-Reply-To: <406976@nixpkgs.nixlore.dev>
References: <406976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406976/commits/69fd01a5079a223d78d1c76dd611490d3e741887
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Eisa01/mpv-scripts/compare/4701419f9b9063a5425f3942ec62cc029599430d...100fea81ae8560c6fb113b1f6bb20857a41a5705
---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index 4dd052a8f994..66cb7033bc60 100644
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ b/pkgs/applications/video/mpv/scripts/eisa01.nix
@@ -12,7 +12,7 @@ let
     let
       self = {
         inherit pname;
-        version = "25-09-2023-unstable-2025-05-14";
+        version = "0-unstable-2025-05-14";
 
         src = fetchFromGitHub {
           owner = "Eisa01";
