From: "Rokas Urbelis" <rokas.urbelis@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-notification: add systemd to buildInputs
Date: Wed, 06 Mar 2024 22:35:55 +0000
Message-ID: <293883.patch.75222b1674de@nixpkgs.nixlore.dev>
In-Reply-To: <293883@nixpkgs.nixlore.dev>
References: <293883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293883/commits/75222b1674de180a074864115f2fc2821118f068
X-GitHub-Login: roxifas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/mpd-notification/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/audio/mpd-notification/default.nix b/pkgs/tools/audio/mpd-notification/default.nix
index 845056c61414..c25adf8483ff 100644
--- a/pkgs/tools/audio/mpd-notification/default.nix
+++ b/pkgs/tools/audio/mpd-notification/default.nix
@@ -8,6 +8,7 @@
 , libnotify
 , libmpdclient
 , discount
+, systemd
 }:
 
 stdenv.mkDerivation rec {
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
     ffmpeg
     libmpdclient
     discount
+    systemd
   ];
 
   installPhase = ''
