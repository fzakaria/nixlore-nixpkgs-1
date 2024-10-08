From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] phosh: 0.41.1 -> 0.44.0
Date: Tue, 08 Oct 2024 16:16:31 +0000
Message-ID: <347307.patch.f2fcce79636e@nixpkgs.nixlore.dev>
In-Reply-To: <347307@nixpkgs.nixlore.dev>
References: <347307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347307/commits/f2fcce79636e8749a261c778aabe843d903759e3
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://phosh.mobi/releases/rel-0.42.0/
- https://phosh.mobi/releases/rel-0.43.0/
- https://phosh.mobi/releases/rel-0.44.0/
---
 pkgs/applications/window-managers/phosh/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index bba1f204da6a..5f3820737308 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -16,6 +16,7 @@
 , pulseaudio
 , evince
 , glib
+, modemmanager
 , gtk4
 , gnome-bluetooth
 , gnome-control-center
@@ -41,12 +42,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phosh";
-  version = "0.41.1";
+  version = "0.44.0";
 
   src = fetchurl {
     # Release tarball which includes subprojects gvc and libcall-ui
     url = with finalAttrs; "https://sources.phosh.mobi/releases/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-Oc6Dltjj+2D3LWZz1eYArqEKEJYYqJPSrScEkxyNhX0=";
+    hash = "sha256-b4yrSC0TzTuh5kl93DeJNh06ZKjvNhTSjhDzmsEuK2g=";
   };
 
   nativeBuildInputs = [
@@ -70,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     evolution-data-server
     pulseaudio
     glib
+    modemmanager
     gcr
     networkmanager
     polkit
