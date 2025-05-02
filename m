From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixxx: remove unused pcre dependency
Date: Fri, 02 May 2025 21:34:40 +0000
Message-ID: <403750.patch.d379c27322e1@nixpkgs.nixlore.dev>
In-Reply-To: <403750@nixpkgs.nixlore.dev>
References: <403750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403750/commits/d379c27322e1fbfe3b541ba9d9fe570c6fd01363
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no mention of pcre in the upstream repo, nor does it appear as a warning when building and removed. It is unused
---
 pkgs/applications/audio/mixxx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index fd404d0e2b45..a90f55870d68 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -32,7 +32,6 @@
   microsoft-gsl,
   mp4v2,
   opusfile,
-  pcre,
   pkg-config,
   portaudio,
   portmidi,
@@ -102,7 +101,6 @@ stdenv.mkDerivation rec {
     microsoft-gsl
     mp4v2
     opusfile
-    pcre
     portaudio
     portmidi
     protobuf
