From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] baresip: enable the pipewire module
Date: Fri, 16 Aug 2024 10:01:30 +0000
Message-ID: <335075.patch.e716d91a5455@nixpkgs.nixlore.dev>
In-Reply-To: <335075@nixpkgs.nixlore.dev>
References: <335075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335075/commits/e716d91a54551a659840dada876416f1d1f84acb
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baresip/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index 0870c2d00995..c93590ea1678 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -19,6 +19,7 @@
   libvpx,
   mpg123,
   openssl,
+  pipewire,
   pkg-config,
   portaudio,
   spandsp3,
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
     libvpx
     mpg123
     openssl
+    pipewire
     portaudio
     spandsp3
     speex
@@ -129,6 +131,7 @@ stdenv.mkDerivation rec {
     "natpmp"
     "netroam"
     "pcp"
+    "pipewire"
     "plc"
     "portaudio"
     "presence"
