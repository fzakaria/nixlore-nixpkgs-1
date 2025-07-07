From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-ffmpeg: add to release-cuda
Date: Mon, 07 Jul 2025 14:18:51 +0000
Message-ID: <423220.patch.1d348e88e024@nixpkgs.nixlore.dev>
In-Reply-To: <423220@nixpkgs.nixlore.dev>
References: <423220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423220/commits/1d348e88e024c8f4d1af6904cee37a727dec9d69
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package overrides ffmpeg and thus can't rely on the ffmpeg build
---
 pkgs/top-level/release-cuda.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index e0bc3c1ee127..2574550342f3 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -90,6 +90,7 @@ let
       gimp3 = linux;
       gpu-screen-recorder = linux;
       gst_all_1.gst-plugins-bad = linux;
+      jellyfin-ffmpeg = linux;
       kdePackages.kdenlive = linux;
       lightgbm = linux;
       llama-cpp = linux;
