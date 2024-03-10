From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtabmap: Include the OpenCV cxxdev output
Date: Sun, 10 Mar 2024 07:44:53 +0000
Message-ID: <294670.patch.94d73227cd04@nixpkgs.nixlore.dev>
In-Reply-To: <294670@nixpkgs.nixlore.dev>
References: <294670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294670/commits/94d73227cd04a0a34849a0b9737a5168d96d8c37
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/rtabmap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/rtabmap/default.nix b/pkgs/applications/video/rtabmap/default.nix
index 200fab274339..c25d89ea2375 100644
--- a/pkgs/applications/video/rtabmap/default.nix
+++ b/pkgs/applications/video/rtabmap/default.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     ## Required
     opencv
+    opencv.cxxdev
     pcl
     liblapack
     xorg.libSM
