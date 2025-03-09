From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdevelop: 5.5.224 -> 5.5.225
Date: Sun, 09 Mar 2025 19:17:53 +0000
Message-ID: <388508.patch.dc5770ff647e@nixpkgs.nixlore.dev>
In-Reply-To: <388508@nixpkgs.nixlore.dev>
References: <388508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388508/commits/dc5770ff647e4783a8b8b9d5f75457cb2b6dd36d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdevelop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
index f881d83dea3f..9593a4c52b32 100644
--- a/pkgs/by-name/gd/gdevelop/package.nix
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -5,14 +5,14 @@
   appimageTools,
 }:
 let
-  version = "5.5.224";
+  version = "5.5.225";
   pname = "gdevelop";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://github.com/4ian/GDevelop/releases/download/v${version}/GDevelop-5-${version}.AppImage";
-        sha256 = "sha256-/o7Yyu5BjRfpg4Tl0ZwN6/KD9Kg4LcEmUqlO7NE/dew=";
+        sha256 = "sha256-ACNmO5hYfLEaJV6wntH4PZoHcB2T/+WFe2E5Ir/5c4U=";
       }
     else
       throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
