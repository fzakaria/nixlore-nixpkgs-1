From: "corite" <me@corite.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: 6.1.1.36333 -> 6.1.5.37534 for darwin and 6.1.1.443 -> 6.1.5.871 for linux
Date: Fri, 26 Jul 2024 16:25:59 +0000
Message-ID: <330212.patch.00f62f37c63d@nixpkgs.nixlore.dev>
In-Reply-To: <330212@nixpkgs.nixlore.dev>
References: <330212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330212/commits/00f62f37c63d67879374f8ee871e4900ade19ce4
X-GitHub-Login: corite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/zoom-us/default.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index e9cb879169e1..cd0d88ad635b 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -48,23 +48,23 @@ let
   # and often with different versions.  We write them on three lines
   # like this (rather than using {}) so that the updater script can
   # find where to edit them.
-  versions.aarch64-darwin = "6.1.1.36333";
-  versions.x86_64-darwin = "6.1.1.36333";
-  versions.x86_64-linux = "6.1.1.443";
+  versions.aarch64-darwin = "6.1.5.37534";
+  versions.x86_64-darwin = "6.1.5.37534";
+  versions.x86_64-linux = "6.1.5.871";
 
   srcs = {
     aarch64-darwin = fetchurl {
       url = "https://zoom.us/client/${versions.aarch64-darwin}/zoomusInstallerFull.pkg?archType=arm64";
       name = "zoomusInstallerFull.pkg";
-      hash = "sha256-CBBJAa7hnz0I2ctEn7DMdzeXEs4x+aEmEr+L42ddqXE=";
+      hash = "sha256-7oDUO3vkEuodO32YPKq9dhYAEnkdG0tFqfa/oxcnDz4=";
     };
     x86_64-darwin = fetchurl {
       url = "https://zoom.us/client/${versions.x86_64-darwin}/zoomusInstallerFull.pkg";
-      hash = "sha256-CHtyL/BdyBVCQOGWjP0H/5GJiq67hPNQxELlvzzUuts=";
+      hash = "sha256-aPxEvJeB9M5L8SjrNtwRKb8ScWPC+4g28TxfIp6Koy4=";
     };
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${versions.x86_64-linux}/zoom_x86_64.pkg.tar.xz";
-      hash = "sha256-2FOAZ3MKusouuWvhxFEcqX+2e+PCF4N5zaz7mc9Mnq4=";
+      hash = "sha256-6HVSMY71b6CB5Ad0ZbZEXXi2hzXm2P5prJjmmPJnRNA=";
     };
   };
 
