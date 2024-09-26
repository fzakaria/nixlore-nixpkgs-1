From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcamera: 0.3.1 -> 0.3.2
Date: Thu, 26 Sep 2024 21:14:16 +0000
Message-ID: <344736.patch.8d8a065cdc8e@nixpkgs.nixlore.dev>
In-Reply-To: <344736@nixpkgs.nixlore.dev>
References: <344736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344736/commits/8d8a065cdc8ea78ed88b9ec8364595bbf6b821c2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.libcamera.org/pipermail/libcamera-devel/2024-September/045145.html
---
 pkgs/by-name/li/libcamera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index 9af2eda79e60..f576c74cc824 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -25,12 +25,12 @@
 
 stdenv.mkDerivation rec {
   pname = "libcamera";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchgit {
     url = "https://git.libcamera.org/libcamera/libcamera.git";
     rev = "v${version}";
-    hash = "sha256-vB7dxBDG0y8YvG/2vCgrhyBJmumGG66Vl7yZwprxj5c=";
+    hash = "sha256-rW1BG5blozQKA73P5vH5dGkwQG5JJzxdOU2GCB3xIns=";
   };
 
   outputs = [ "out" "dev" ];
