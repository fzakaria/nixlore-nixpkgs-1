From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] firmware-updater: pin in flutter329
Date: Fri, 20 Jun 2025 17:20:08 +0000
Message-ID: <418484.patch.061632b8ff40@nixpkgs.nixlore.dev>
In-Reply-To: <418484@nixpkgs.nixlore.dev>
References: <418484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418484/commits/061632b8ff4019b69dfd426c3f13b90fd00ac7c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce4d778179f86babed9c54875f42c89b47e9697d)
---
 pkgs/by-name/fi/firmware-updater/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firmware-updater/package.nix b/pkgs/by-name/fi/firmware-updater/package.nix
index ec75a2e8eb65..b88ad94a9c21 100644
--- a/pkgs/by-name/fi/firmware-updater/package.nix
+++ b/pkgs/by-name/fi/firmware-updater/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   writeText,
-  flutter,
+  flutter329,
   fetchFromGitHub,
 }:
 
-flutter.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "firmware-updater";
   version = "0-unstable-2024-20-11";
 
