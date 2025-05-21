From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] finamp: pin in flutter329
Date: Wed, 21 May 2025 05:14:44 +0000
Message-ID: <409286.patch.58d68d16027c@nixpkgs.nixlore.dev>
In-Reply-To: <409286@nixpkgs.nixlore.dev>
References: <409286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409286/commits/58d68d16027c3bc541f2bbeda61f83633e4cb431
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finamp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
index c0c2c69ddd9a..88faddb00d3a 100644
--- a/pkgs/by-name/fi/finamp/package.nix
+++ b/pkgs/by-name/fi/finamp/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  flutter,
+  flutter329,
   mpv-unwrapped,
   patchelf,
   fetchFromGitHub,
@@ -11,7 +11,7 @@
 let
   version = "0.9.16-beta";
 in
-flutter.buildFlutterApplication {
+flutter329.buildFlutterApplication {
   inherit version;
   pname = "finamp";
   src = fetchFromGitHub {
