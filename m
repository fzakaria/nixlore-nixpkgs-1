From: "davidsierradz" <davidsierradz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-audio-idle-inhibit: unstable-2023-08-09 -> v0.1.2
Date: Fri, 20 Sep 2024 22:10:09 +0000
Message-ID: <343372.patch.70e5676704f9@nixpkgs.nixlore.dev>
In-Reply-To: <343372@nixpkgs.nixlore.dev>
References: <343372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343372/commits/70e5676704f99eebd75704d6dd257180c16e5808
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
index 423c932f97d0..f33f75a99492 100644
--- a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
+++ b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
@@ -9,15 +9,15 @@
 , wayland-protocols
 , wayland-scanner
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "sway-audio-idle-inhibit";
-  version = "unstable-2023-08-09";
+  version = "v0.1.2";
 
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = "SwayAudioIdleInhibit";
-    rev = "c850bc4812216d03e05083c69aa05326a7fab9c7";
-    hash = "sha256-MKzyF5xY0uJ/UWewr8VFrK0y7ekvcWpMv/u9CHG14gs=";
+    rev = version;
+    hash = "sha256-6bdIkNosp/mzH5SiyK6Mox/z8kuFk5RLMmcFZ2VIi0g=";
   };
 
   nativeBuildInputs = [
