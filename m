From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.fingers: 2.2.2 -> 2.4.0
Date: Tue, 22 Apr 2025 22:00:40 +0000
Message-ID: <400951.patch.17e90629c2b6@nixpkgs.nixlore.dev>
In-Reply-To: <400951@nixpkgs.nixlore.dev>
References: <400951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400951/commits/17e90629c2b6cadaea9d7fcc7d6a8d7ec6d48748
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/tmux-fingers/default.nix | 4 ++--
 pkgs/misc/tmux-plugins/tmux-fingers/shards.nix  | 5 +++++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/tmux-fingers/default.nix b/pkgs/misc/tmux-plugins/tmux-fingers/default.nix
index b9cc9abb40bf..9feecf8fcf2f 100644
--- a/pkgs/misc/tmux-plugins/tmux-fingers/default.nix
+++ b/pkgs/misc/tmux-plugins/tmux-fingers/default.nix
@@ -7,13 +7,13 @@
 let
   fingers = crystal.buildCrystalPackage rec {
     format = "shards";
-    version = "2.2.2";
+    version = "2.4.0";
     pname = "fingers";
     src = fetchFromGitHub {
       owner = "Morantron";
       repo = "tmux-fingers";
       rev = "${version}";
-      sha256 = "sha256-m9QON7diHVEDnnv/alXCJOG+BnfrAKygScrubZZ605I=";
+      sha256 = "sha256-bUxwJwOl7195jsbrimMOZNTOUGpkFF0lYYiRkc//bY4=";
     };
 
     shardsFile = ./shards.nix;
diff --git a/pkgs/misc/tmux-plugins/tmux-fingers/shards.nix b/pkgs/misc/tmux-plugins/tmux-fingers/shards.nix
index 9367ddf7b1a7..9b8136af9bd9 100644
--- a/pkgs/misc/tmux-plugins/tmux-fingers/shards.nix
+++ b/pkgs/misc/tmux-plugins/tmux-fingers/shards.nix
@@ -4,6 +4,11 @@
     rev = "v3.0.0";
     sha256 = "0mj5xvpiif1vhg4qds938p9zb5a47qzl397ybz1l1jks0gg361wq";
   };
+  tablo = {
+    url = "https://github.com/hutou/tablo.git";
+    rev = "v0.10.1";
+    sha256 = "0aavacqa35y3zlrllw83bkmj27fmxph5h07ni5l0nx11w1m0l5j4";
+  };
   xdg_base_directory = {
     url = "https://github.com/tijn/xdg_base_directory.git";
     rev = "60bf28dc060c221d5af52727927e92b840022eb0";
