From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] citrix-workspace: 24.11.0.85 -> 25.03.0.66
Date: Mon, 28 Apr 2025 20:05:27 +0000
Message-ID: <402609.patch.0b1c37de10ba@nixpkgs.nixlore.dev>
In-Reply-To: <402609@nixpkgs.nixlore.dev>
References: <402609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402609/commits/0b1c37de10ba576eb144a9f344a4df9b61f4071b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../networking/remote/citrix-workspace/generic.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 02e62db39aff..2fd1b5c70be3 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -42,6 +42,7 @@
   cacert,
   systemd,
   libcxx,
+  sane-backends,
   symlinkJoin,
   libpulseaudio,
   pcsclite,
@@ -54,8 +55,6 @@
   libjson,
   libsecret,
   libcanberra-gtk3,
-  sane-backends,
-
   homepage,
   version,
   prefix,
@@ -175,6 +174,7 @@ stdenv.mkDerivation rec {
     openssl'
     pango
     pcsclite
+    sane-backends
     speex
     (lib.getLib systemd)
     stdenv.cc.cc
