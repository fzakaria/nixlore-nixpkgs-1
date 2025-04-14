From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] [Backport release-24.11] linuxPackages.vhba: 20240917 -> 20250329 (#397358)
Date: Mon, 14 Apr 2025 21:02:45 +0000
Message-ID: <398678.patch.f9ebe33a928b@nixpkgs.nixlore.dev>
In-Reply-To: <398678@nixpkgs.nixlore.dev>
References: <398678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398678/commits/f9ebe33a928b5d529c895202263a5ce46bdf12f7
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxPackages.vhba: 20240917 -> 20250329 (#394594)

fix https://github.com/NixOS/nixpkgs/issues/393534

(cherry picked from commit ae1e0b0b6df42496cc613556a4d2360d3e96f1c3)

Co-authored-by: R. RyanTM <ryantm-bot@ryantm.com>
---
 pkgs/applications/emulators/cdemu/vhba.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/cdemu/vhba.nix b/pkgs/applications/emulators/cdemu/vhba.nix
index 5ef0048324a4..5e73d2acb5cc 100644
--- a/pkgs/applications/emulators/cdemu/vhba.nix
+++ b/pkgs/applications/emulators/cdemu/vhba.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vhba";
-  version = "20240917";
+  version = "20250329";
 
   src = fetchurl {
     url = "mirror://sourceforge/cdemu/vhba-module-${version}.tar.xz";
-    hash = "sha256-zjTLriw2zvjX0Jxfa9QtaHG5tTC7cLTKEA+WSCP+Dpg=";
+    hash = "sha256-piog1yDd8M/lpTIo9FE9SY2JwurZ6a8LG2lZ/4EmB14=";
   };
 
   makeFlags = kernelModuleMakeFlags ++ [
