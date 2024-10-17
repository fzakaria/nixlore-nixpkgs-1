From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libguestfs: update maintainership
Date: Thu, 17 Oct 2024 18:28:59 +0000
Message-ID: <349339.patch.1f278dea8830@nixpkgs.nixlore.dev>
In-Reply-To: <349339@nixpkgs.nixlore.dev>
References: <349339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349339/commits/1f278dea883005a4ef19889fba434cf920bdc71f
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs-appliance/package.nix | 1 +
 pkgs/by-name/li/libguestfs/package.nix           | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
index 52cd8be51383..2de991519e0a 100644
--- a/pkgs/by-name/li/libguestfs-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance/package.nix
@@ -29,6 +29,7 @@ stdenvNoCC.mkDerivation rec {
       gpl2Plus
       lgpl2Plus
     ];
+    maintainers = with maintainers; [ lukts30 ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 06c1567b89f7..33ed25d6d52f 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -183,7 +183,10 @@ stdenv.mkDerivation rec {
       lgpl21Plus
     ];
     homepage = "https://libguestfs.org/";
-    maintainers = with maintainers; [ offline ];
+    maintainers = with maintainers; [
+      offline
+      lukts30
+    ];
     platforms = platforms.linux;
     # this is to avoid "output size exceeded"
     hydraPlatforms = if appliance != null then appliance.meta.hydraPlatforms else platforms.linux;
