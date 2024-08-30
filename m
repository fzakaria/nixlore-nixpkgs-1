From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! home-assistant-custom-lovelace-modules.weather-chart-card: init at 2.4.9
Date: Fri, 30 Aug 2024 11:42:26 +0000
Message-ID: <338388.patch.3aaf2fd56786@nixpkgs.nixlore.dev>
In-Reply-To: <338388@nixpkgs.nixlore.dev>
References: <338388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338388/commits/3aaf2fd5678695fa69024999876038e35f7c9ffc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/weather-chart-card/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix
index d1fd6e32db0c..9cac16df3cd4 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix
@@ -1,6 +1,7 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
 }:
 
 buildNpmPackage rec {
