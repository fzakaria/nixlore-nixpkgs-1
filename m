From: "John Hui" <11800204+j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update obs-webkitgtk.nix
Date: Tue, 30 Jan 2024 02:37:21 +0000
Message-ID: <284887.patch.3c633b158dae@nixpkgs.nixlore.dev>
In-Reply-To: <284887@nixpkgs.nixlore.dev>
References: <284887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284887/commits/3c633b158dae350bb597bcbeeb846125594039d7
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Franz Pletz <fpletz@fnordicwalking.de>
---
 pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix b/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix
index 7a59efc795b2..2297636f7557 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-webkitgtk";
-  version = "ddf230852c3c338e69b248bdf453a0630f1298a7";
+  version = "unstable-2023-11-10";
 
   src = fetchFromGitHub {
     owner = "fzwoch";
