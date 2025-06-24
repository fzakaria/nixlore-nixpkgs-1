From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] citrix_workspace: fix tray icon
Date: Tue, 24 Jun 2025 22:24:48 +0000
Message-ID: <419707.patch.a3b66b2eee8c@nixpkgs.nixlore.dev>
In-Reply-To: <419707@nixpkgs.nixlore.dev>
References: <419707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419707/commits/a3b66b2eee8ca526d56079a19f3cbffe6ad9a7f6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../applications/networking/remote/citrix-workspace/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 35f7f893a8d3..d7a3050a3f76 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -56,6 +56,7 @@
   libcanberra-gtk3,
   sane-backends,
   fetchurl,
+  libappindicator-gtk3,
 
   homepage,
   version,
@@ -190,6 +191,7 @@ stdenv.mkDerivation rec {
     glib
     glib-networking
     pcsclite
+    libappindicator-gtk3
 
     xorg.libX11
     xorg.libXScrnSaver
