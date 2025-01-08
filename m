From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] phosh-mobile-settings: 0.41.0 -> 0.44.0
Date: Wed, 08 Jan 2025 02:31:33 +0000
Message-ID: <372008.patch.424a782c03a9@nixpkgs.nixlore.dev>
In-Reply-To: <372008@nixpkgs.nixlore.dev>
References: <372008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372008/commits/424a782c03a970ad067ed456bac6c97fb80c14bf
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/phosh/phosh-mobile-settings.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
index 00a71e457e1d..d7acf3e46a3d 100644
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
@@ -10,6 +10,7 @@
 , wrapGAppsHook4
 , desktop-file-utils
 , feedbackd
+, gnome-desktop
 , gtk4
 , libadwaita
 , lm_sensors
@@ -23,7 +24,7 @@
 
 stdenv.mkDerivation rec {
   pname = "phosh-mobile-settings";
-  version = "0.41.0";
+  version = "0.44.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
     owner = "Phosh";
     repo = "phosh-mobile-settings";
     rev = "v${version}";
-    hash = "sha256-t5qngjQcjPltUGbcZ+CF5FbZtZkV/cD3xUhuApQbKHo=";
+    hash = "sha256-ysQ0lwCS1bQLRQg2aoauyAYnhAqM5B7c3neKJvqcsjw=";
   };
 
   nativeBuildInputs = [
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     desktop-file-utils
     feedbackd
+    gnome-desktop
     gtk4
     libadwaita
     lm_sensors
