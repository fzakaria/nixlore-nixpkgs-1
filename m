From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] libretro: fix package versions
Date: Fri, 10 Jan 2025 18:16:19 +0000
Message-ID: <372719.patch.246685039095@nixpkgs.nixlore.dev>
In-Reply-To: <372719@nixpkgs.nixlore.dev>
References: <372719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372719/commits/24668503909514e673b64b4a71d9fa549a94c0c2
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are not package version changes, we are just updating to match
expected version for maintainers/scripts/update.nix script.
---
 pkgs/applications/emulators/libretro/cores/beetle-supafaust.nix | 2 +-
 pkgs/applications/emulators/libretro/cores/desmume2015.nix      | 2 +-
 pkgs/applications/emulators/libretro/cores/mame2000.nix         | 2 +-
 pkgs/applications/emulators/libretro/cores/mame2015.nix         | 2 +-
 pkgs/applications/emulators/libretro/cores/mame2016.nix         | 2 +-
 pkgs/applications/emulators/libretro/cores/mesen.nix            | 2 +-
 pkgs/applications/emulators/libretro/cores/mrboom.nix           | 2 +-
 pkgs/applications/emulators/libretro/cores/opera.nix            | 2 +-
 pkgs/applications/emulators/libretro/cores/snes9x2010.nix       | 2 +-
 pkgs/applications/emulators/libretro/cores/thepowdertoy.nix     | 2 +-
 10 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/beetle-supafaust.nix b/pkgs/applications/emulators/libretro/cores/beetle-supafaust.nix
index 3f8d18fec719..a026f22faa9b 100644
--- a/pkgs/applications/emulators/libretro/cores/beetle-supafaust.nix
+++ b/pkgs/applications/emulators/libretro/cores/beetle-supafaust.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-supafaust";
-  version = "0-unstable-2024-10-01";
+  version = "0-unstable-2024-09-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/libretro/cores/desmume2015.nix b/pkgs/applications/emulators/libretro/cores/desmume2015.nix
index 6b654234aee6..d31091595f1e 100644
--- a/pkgs/applications/emulators/libretro/cores/desmume2015.nix
+++ b/pkgs/applications/emulators/libretro/cores/desmume2015.nix
@@ -10,7 +10,7 @@
 }:
 mkLibretroCore {
   core = "desmume2015";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2022-04-05";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/libretro/cores/mame2000.nix b/pkgs/applications/emulators/libretro/cores/mame2000.nix
index fd3448e8cb37..c10646ee74a0 100644
--- a/pkgs/applications/emulators/libretro/cores/mame2000.nix
+++ b/pkgs/applications/emulators/libretro/cores/mame2000.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "mame2000";
-  version = "0-unstable-2024-11-01";
+  version = "0-unstable-2024-07-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/libretro/cores/mame2015.nix b/pkgs/applications/emulators/libretro/cores/mame2015.nix
index 8096a99a089d..feb2523f512c 100644
--- a/pkgs/applications/emulators/libretro/cores/mame2015.nix
+++ b/pkgs/applications/emulators/libretro/cores/mame2015.nix
@@ -7,7 +7,7 @@
 }:
 mkLibretroCore {
   core = "mame2015";
-  version = "0-unstable-2023-11-01";
+  version = "0-unstable-2023-10-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/libretro/cores/mame2016.nix b/pkgs/applications/emulators/libretro/cores/mame2016.nix
index 221940e06eaa..d9f9cdb75c26 100644
--- a/pkgs/applications/emulators/libretro/cores/mame2016.nix
+++ b/pkgs/applications/emulators/libretro/cores/mame2016.nix
@@ -8,7 +8,7 @@
 }:
 mkLibretroCore {
   core = "mame2016";
-  version = "0-unstable-2024-04-06";
+  version = "0-unstable-2022-04-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/libretro/cores/mesen.nix b/pkgs/applications/emulators/libretro/cores/mesen.nix
index db70f2dcd62a..13e0bab8a8ed 100644
--- a/pkgs/applications/emulators/libretro/cores/mesen.nix
+++ b/pkgs/applications/emulators/libretro/cores/mesen.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mesen";
-  version = "0.9.9-unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/libretro/cores/mrboom.nix b/pkgs/applications/emulators/libretro/cores/mrboom.nix
index a4f9510d564d..1d6f38bf026a 100644
--- a/pkgs/applications/emulators/libretro/cores/mrboom.nix
+++ b/pkgs/applications/emulators/libretro/cores/mrboom.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore rec {
   core = "mrboom";
-  version = "5.5-unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "Javanaise";
diff --git a/pkgs/applications/emulators/libretro/cores/opera.nix b/pkgs/applications/emulators/libretro/cores/opera.nix
index 5b3c12b73f52..c5b47da90357 100644
--- a/pkgs/applications/emulators/libretro/cores/opera.nix
+++ b/pkgs/applications/emulators/libretro/cores/opera.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "opera";
-  version = "0-unstable-2024-10-17";
+  version = "0-unstable-2024-10-16";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/libretro/cores/snes9x2010.nix b/pkgs/applications/emulators/libretro/cores/snes9x2010.nix
index a9e1f27911cd..7f0624716e60 100644
--- a/pkgs/applications/emulators/libretro/cores/snes9x2010.nix
+++ b/pkgs/applications/emulators/libretro/cores/snes9x2010.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore rec {
   core = "snes9x2010";
-  version = "0-unstable-2024-11-18";
+  version = "0-unstable-2024-11-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/libretro/cores/thepowdertoy.nix b/pkgs/applications/emulators/libretro/cores/thepowdertoy.nix
index ae74646706e2..791877778ebb 100644
--- a/pkgs/applications/emulators/libretro/cores/thepowdertoy.nix
+++ b/pkgs/applications/emulators/libretro/cores/thepowdertoy.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "thepowdertoy";
-  version = "0-unstable-2024-10-01";
+  version = "0-unstable-2024-09-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
