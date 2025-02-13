From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] citrix-workspace: bump llvm
Date: Thu, 13 Feb 2025 22:05:23 +0000
Message-ID: <381874.patch.5da19e6cada3@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/5da19e6cada34f2c7653769feb317adb15953b7e
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/citrix-workspace/generic.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index f07ed6b3bf5a..e7772624061e 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -3,7 +3,7 @@
 , heimdal, krb5, libsoup_2_4, libvorbis, speex, openssl, zlib, xorg, pango, gtk2
 , gnome2, libgbm, nss, nspr, gtk_engines, freetype, dconf, libpng12, libxml2
 , libjpeg, libredirect, tzdata, cacert, systemd, libcxx, symlinkJoin
-, libpulseaudio, pcsclite, glib-networking, llvmPackages_12, opencv4
+, libpulseaudio, pcsclite, glib-networking, llvmPackages, opencv4
 , libfaketime
 , libinput, libcap, libjson, libsecret, libcanberra-gtk3
 
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
     libsoup_2_4
     libvorbis
     libxml2
-    llvmPackages_12.libunwind
+    llvmPackages.libunwind
     libgbm
     nspr
     nss
