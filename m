From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] libopenmpt: depend on PortAudio C++ bindings
Date: Mon, 31 Mar 2025 19:24:10 +0000
Message-ID: <394989.patch.284c757608ed@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/284c757608edbadbba9a4f55dc28cf8fa1edc825
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenmpt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libopenmpt/package.nix b/pkgs/by-name/li/libopenmpt/package.nix
index 5187644b1710..6fc232f0f83f 100644
--- a/pkgs/by-name/li/libopenmpt/package.nix
+++ b/pkgs/by-name/li/libopenmpt/package.nix
@@ -8,7 +8,7 @@
   mpg123,
   libogg,
   libvorbis,
-  portaudio,
+  portaudiocpp,
   libsndfile,
   flac,
   usePulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     mpg123
     libogg
     libvorbis
-    portaudio
+    portaudiocpp
     libsndfile
     flac
   ]
