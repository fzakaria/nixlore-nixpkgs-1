From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: add libglvnd to runtimeDependencies
Date: Sun, 03 Dec 2023 17:57:23 +0000
Message-ID: <271900.patch.92ac18ff4683@nixpkgs.nixlore.dev>
In-Reply-To: <271900@nixpkgs.nixlore.dev>
References: <271900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271900/commits/92ac18ff4683d5b94c1c7fc07b0904ded3674f86
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ef9ee885717c8c7a4e93fefcd6e2ca431b166e1)
---
 pkgs/servers/sunshine/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
index b5b855a4b698..1767b544f21a 100644
--- a/pkgs/servers/sunshine/default.nix
+++ b/pkgs/servers/sunshine/default.nix
@@ -31,6 +31,7 @@
 , libepoxy
 , libva
 , libvdpau
+, libglvnd
 , numactl
 , amf-headers
 , intel-media-sdk
@@ -131,6 +132,7 @@ stdenv.mkDerivation rec {
     mesa
     xorg.libXrandr
     libxcb
+    libglvnd
   ];
 
   cmakeFlags = [
