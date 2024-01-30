From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix
Date: Tue, 30 Jan 2024 02:37:22 +0000
Message-ID: <284887.patch.c55f3fcf845b@nixpkgs.nixlore.dev>
In-Reply-To: <284887@nixpkgs.nixlore.dev>
References: <284887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284887/commits/c55f3fcf845ba685837df70ec0efac9a5204272a
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Hui <11800204+j-hui@users.noreply.github.com>
---
 pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix b/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix
index 2297636f7557..fcf426bde635 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "fzwoch";
     repo = "obs-webkitgtk";
-    rev = version;
+    rev = "ddf230852c3c338e69b248bdf453a0630f1298a7";
     hash = "sha256-DU2w9dRgqWniTE76KTAtFdxIN82VKa/CS6ZdfNcTMto=";
   };
 
