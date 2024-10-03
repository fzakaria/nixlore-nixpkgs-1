From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] fishPlugins.*: fix versions
Date: Thu, 03 Oct 2024 01:22:05 +0000
Message-ID: <346040.patch.0b1b3432a7f0@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/0b1b3432a7f0877701731632c5d5acbbdebd4d7c
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/bass.nix                | 2 +-
 pkgs/shells/fish/plugins/bobthefish.nix          | 2 +-
 pkgs/shells/fish/plugins/bobthefisher.nix        | 2 +-
 pkgs/shells/fish/plugins/clownfish.nix           | 2 +-
 pkgs/shells/fish/plugins/colored-man-pages.nix   | 2 +-
 pkgs/shells/fish/plugins/foreign-env/default.nix | 2 +-
 pkgs/shells/fish/plugins/fzf.nix                 | 2 +-
 pkgs/shells/fish/plugins/grc.nix                 | 2 +-
 pkgs/shells/fish/plugins/humantime-fish.nix      | 2 +-
 pkgs/shells/fish/plugins/hydro.nix               | 2 +-
 pkgs/shells/fish/plugins/z.nix                   | 2 +-
 11 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/shells/fish/plugins/bass.nix b/pkgs/shells/fish/plugins/bass.nix
index 35b36e29d544..01fea3c8a0e5 100644
--- a/pkgs/shells/fish/plugins/bass.nix
+++ b/pkgs/shells/fish/plugins/bass.nix
@@ -2,7 +2,7 @@
 
 buildFishPlugin rec {
   pname = "bass";
-  version = "unstable-2021-02-18";
+  version = "1.0-unstable-2021-02-18";
 
   src = fetchFromGitHub {
     owner = "edc";
diff --git a/pkgs/shells/fish/plugins/bobthefish.nix b/pkgs/shells/fish/plugins/bobthefish.nix
index ea57eb546655..e4b7ead97694 100644
--- a/pkgs/shells/fish/plugins/bobthefish.nix
+++ b/pkgs/shells/fish/plugins/bobthefish.nix
@@ -5,7 +5,7 @@
 }:
 buildFishPlugin {
   pname = "bobthefish";
-  version = "unstable-2023-06-16";
+  version = "0-unstable-2023-06-16";
 
   src = fetchFromGitHub {
     owner = "oh-my-fish";
diff --git a/pkgs/shells/fish/plugins/bobthefisher.nix b/pkgs/shells/fish/plugins/bobthefisher.nix
index 20c79ffcdd5a..db114704c79c 100644
--- a/pkgs/shells/fish/plugins/bobthefisher.nix
+++ b/pkgs/shells/fish/plugins/bobthefisher.nix
@@ -5,7 +5,7 @@
 }:
 buildFishPlugin {
   pname = "bobthefisher";
-  version = "unstable-2023-10-25";
+  version = "0-unstable-2023-10-25";
 
   src = fetchFromGitHub {
     owner = "Scrumplex";
diff --git a/pkgs/shells/fish/plugins/clownfish.nix b/pkgs/shells/fish/plugins/clownfish.nix
index cd5c997d3114..90b1f0b86c9c 100644
--- a/pkgs/shells/fish/plugins/clownfish.nix
+++ b/pkgs/shells/fish/plugins/clownfish.nix
@@ -2,7 +2,7 @@
 
 buildFishPlugin {
   pname = "clownfish";
-  version = "unstable-2021-01-17";
+  version = "0-unstable-2021-01-17";
 
   src = fetchFromGitHub {
     owner = "IlanCosman";
diff --git a/pkgs/shells/fish/plugins/colored-man-pages.nix b/pkgs/shells/fish/plugins/colored-man-pages.nix
index 435ce6e5c410..07222395b63b 100644
--- a/pkgs/shells/fish/plugins/colored-man-pages.nix
+++ b/pkgs/shells/fish/plugins/colored-man-pages.nix
@@ -2,7 +2,7 @@
 
 buildFishPlugin rec {
   pname = "colored-man-pages";
-  version = "unstable-2022-04-30";
+  version = "0-unstable-2022-04-30";
 
   src = fetchFromGitHub {
     owner = "patrickf1";
diff --git a/pkgs/shells/fish/plugins/foreign-env/default.nix b/pkgs/shells/fish/plugins/foreign-env/default.nix
index fd5c38682995..4b317571b299 100644
--- a/pkgs/shells/fish/plugins/foreign-env/default.nix
+++ b/pkgs/shells/fish/plugins/foreign-env/default.nix
@@ -2,7 +2,7 @@
 
 buildFishPlugin {
   pname = "foreign-env";
-  version = "unstable-2020-02-09";
+  version = "0-unstable-2020-02-09";
 
   src = fetchFromGitHub {
     owner = "oh-my-fish";
diff --git a/pkgs/shells/fish/plugins/fzf.nix b/pkgs/shells/fish/plugins/fzf.nix
index fa7e33da6a74..66e1c562ec5e 100644
--- a/pkgs/shells/fish/plugins/fzf.nix
+++ b/pkgs/shells/fish/plugins/fzf.nix
@@ -5,7 +5,7 @@
 }:
 buildFishPlugin rec {
   pname = "fzf";
-  version = "unstable-2021-05-12";
+  version = "0.16.6-unstable-2021-05-12";
 
   src = fetchFromGitHub {
     owner = "jethrokuan";
diff --git a/pkgs/shells/fish/plugins/grc.nix b/pkgs/shells/fish/plugins/grc.nix
index 1149c082cac0..9e74ae44088f 100644
--- a/pkgs/shells/fish/plugins/grc.nix
+++ b/pkgs/shells/fish/plugins/grc.nix
@@ -2,7 +2,7 @@
 
 buildFishPlugin {
   pname = "grc";
-  version = "unstable-2022-05-24";
+  version = "0-unstable-2022-05-24";
 
   src = fetchFromGitHub {
     owner = "oh-my-fish";
diff --git a/pkgs/shells/fish/plugins/humantime-fish.nix b/pkgs/shells/fish/plugins/humantime-fish.nix
index 8e1c960e59e5..417967b72c5f 100644
--- a/pkgs/shells/fish/plugins/humantime-fish.nix
+++ b/pkgs/shells/fish/plugins/humantime-fish.nix
@@ -6,7 +6,7 @@
 }:
 buildFishPlugin rec {
   pname = "humantime-fish";
-  version = "unstable-2022-04-08";
+  version = "1.0.0-unstable-2022-04-08";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
index 38e866ef8b33..7e3f86c347eb 100644
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ b/pkgs/shells/fish/plugins/hydro.nix
@@ -2,7 +2,7 @@
 
 buildFishPlugin rec {
   pname = "hydro";
-  version = "unstable-2024-03-24";
+  version = "0-unstable-2024-03-24";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
diff --git a/pkgs/shells/fish/plugins/z.nix b/pkgs/shells/fish/plugins/z.nix
index 207c68a43d76..722cafa90d02 100644
--- a/pkgs/shells/fish/plugins/z.nix
+++ b/pkgs/shells/fish/plugins/z.nix
@@ -5,7 +5,7 @@
 }:
 buildFishPlugin rec {
   pname = "z";
-  version = "unstable-2022-04-08";
+  version = "0-unstable-2022-04-08";
 
   src = fetchFromGitHub {
     owner = "jethrokuan";
