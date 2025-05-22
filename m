From: "Taha" <62564400+mt190502@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update(virt-manager): add libayatana dependency
Date: Thu, 22 May 2025 10:46:20 +0000
Message-ID: <409707.patch.cc7b4c210631@nixpkgs.nixlore.dev>
In-Reply-To: <409707@nixpkgs.nixlore.dev>
References: <409707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409707/commits/cc7b4c2106318c2e0685daf350e15ca8def680a7
X-GitHub-Login: mt190502
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virt-manager/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 593cd4d63c78..51cc106e8887 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -19,6 +19,7 @@
   adwaita-icon-theme,
   gtksourceview4,
   xorriso,
+  libayatana-appindicator-gtk3,
   spiceSupport ? true,
   spice-gtk ? null,
   gst_all_1 ? null,
@@ -69,6 +70,7 @@ stdenv.mkDerivation rec {
       gsettings-desktop-schemas
       libosinfo
       gtksourceview4
+      libayatana-appindicator-gtk3
     ]
     ++ lib.optionals spiceSupport [
       gst_all_1.gst-plugins-base
