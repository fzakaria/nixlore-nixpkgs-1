From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] soundwireserver: format with nixfmt-rfc-style
Date: Mon, 14 Oct 2024 07:03:11 +0000
Message-ID: <348465.patch.e8de4992b8e1@nixpkgs.nixlore.dev>
In-Reply-To: <348465@nixpkgs.nixlore.dev>
References: <348465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348465/commits/e8de4992b8e12bab532c47cb17735561ee42f789
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/soundwireserver/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/soundwireserver/default.nix b/pkgs/applications/audio/soundwireserver/default.nix
index b296ebdad602..7a761fc5f1ad 100644
--- a/pkgs/applications/audio/soundwireserver/default.nix
+++ b/pkgs/applications/audio/soundwireserver/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, qt5
-, autoPatchelfHook
-, unzip
-, fetchzip
-, portaudio
+{
+  lib,
+  qt5,
+  autoPatchelfHook,
+  unzip,
+  fetchzip,
+  portaudio,
 }:
 
 qt5.mkDerivation {
