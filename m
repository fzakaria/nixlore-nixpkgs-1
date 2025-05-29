From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.eisa01.smart-copy-paste-2: 0-unstable-2025-05-08 -> 25-09-2023-unstable-2025-05-14
Date: Thu, 29 May 2025 08:18:38 +0000
Message-ID: <412005.patch.0acc5bba1e12@nixpkgs.nixlore.dev>
In-Reply-To: <412005@nixpkgs.nixlore.dev>
References: <412005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412005/commits/0acc5bba1e12d32e824a4ee7951764ae3494324e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index 508b1fdf64e4..4dd052a8f994 100644
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ b/pkgs/applications/video/mpv/scripts/eisa01.nix
@@ -12,13 +12,13 @@ let
     let
       self = {
         inherit pname;
-        version = "0-unstable-2025-05-08";
+        version = "25-09-2023-unstable-2025-05-14";
 
         src = fetchFromGitHub {
           owner = "Eisa01";
           repo = "mpv-scripts";
-          rev = "4701419f9b9063a5425f3942ec62cc029599430d";
-          hash = "sha256-QXpuqViVXIGCDbX0OVjDW7E67odZTMbk1iXfz7bBasU=";
+          rev = "100fea81ae8560c6fb113b1f6bb20857a41a5705";
+          hash = "sha256-bMEKsHrJ+mgG7Vqpzj4TAr7Hehq2o2RuneowhrDCd5k=";
           # avoid downloading screenshots and videos
           sparseCheckout = [
             "scripts/"
