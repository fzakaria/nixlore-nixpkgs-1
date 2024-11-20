From: "Adam JOLY" <adjoly@student.42angouleme.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: 7.0.3495.6 -> 7.0.3495.15
Date: Wed, 20 Nov 2024 12:25:47 +0000
Message-ID: <357550.patch.510d49f3f97c@nixpkgs.nixlore.dev>
In-Reply-To: <357550@nixpkgs.nixlore.dev>
References: <357550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357550/commits/510d49f3f97c9a055d87555738df79284e3652ed
X-GitHub-Login: KeyZox71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 81a1da428913..b36dbbed9e29 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -24,7 +24,7 @@ let
   vivaldiName = if isSnapshot then "vivaldi-snapshot" else "vivaldi";
 in stdenv.mkDerivation rec {
   pname = "vivaldi";
-  version = "7.0.3495.6";
+  version = "7.0.3495.15";
 
   suffix = {
     aarch64-linux = "arm64";
@@ -34,8 +34,8 @@ in stdenv.mkDerivation rec {
   src = fetchurl {
     url = "https://downloads.vivaldi.com/${branch}/vivaldi-${branch}_${version}-1_${suffix}.deb";
     hash = {
-      aarch64-linux = "sha256-6jr1TFhwBTaAc/UpG5yBj6A09kytmtuKVbgPgvXMpoI=";
-      x86_64-linux = "sha256-dbBdmqoY4x6+zwiWe+eRjrd0jeww3ANZNDDYH79uxaU=";
+      aarch64-linux = "sha256-jE3QjgXk75DH61AyEez6IaycX+cMH1RMPLACDL7uDbM=";
+      x86_64-linux = "sha256-zhHMwtHq5NsQ1Yr9Xs+GhDTIXbR2cv6zppW+t1IIMRA";
     }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
