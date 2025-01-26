From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfin: 10.10.3 -> 10.10.5
Date: Sun, 26 Jan 2025 22:01:54 +0000
Message-ID: <377140.patch.8c4306767fb7@nixpkgs.nixlore.dev>
In-Reply-To: <377140@nixpkgs.nixlore.dev>
References: <377140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377140/commits/8c4306767fb7adf7c221aadc5e68a86dc1e34203
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d9867ac833ca8a6171a15c3b2aa65c66369a688)
---
 pkgs/by-name/je/jellyfin/nuget-deps.json | 16 ++++++++--------
 pkgs/by-name/je/jellyfin/package.nix     |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin/nuget-deps.json b/pkgs/by-name/je/jellyfin/nuget-deps.json
index 9ad076d73687..c3532ce18f53 100644
--- a/pkgs/by-name/je/jellyfin/nuget-deps.json
+++ b/pkgs/by-name/je/jellyfin/nuget-deps.json
@@ -11,13 +11,13 @@
   },
   {
     "pname": "BlurHashSharp",
-    "version": "1.3.3",
-    "hash": "sha256-Zrea7/O9ARyM65xokZU9M0Lx/WsriJ1gclWB17oOQKU="
+    "version": "1.3.4",
+    "hash": "sha256-xBTjBMTrN8M4gsPJSW3YIuu6Zi44xBkDHJF4FudOIts="
   },
   {
     "pname": "BlurHashSharp.SkiaSharp",
-    "version": "1.3.3",
-    "hash": "sha256-yarsi8uxOGFOx79iUts3443a79pd8NYcKy8Va2g+baw="
+    "version": "1.3.4",
+    "hash": "sha256-P0ObHZ6/lSwLjG7+uTgzmTcwCfDGisz8GFzlnDjctgY="
   },
   {
     "pname": "CommandLineParser",
@@ -546,8 +546,8 @@
   },
   {
     "pname": "NEbml",
-    "version": "0.11.0",
-    "hash": "sha256-rYZ2COiYjYSFpPipoBf1MrNMSEVrL1+/E8MhOwF/M0s="
+    "version": "0.12.0",
+    "hash": "sha256-Ij6p0bfCagTCxcKBppCQAqZMmxARJMCGsktyPSDGoFc="
   },
   {
     "pname": "Newtonsoft.Json",
@@ -1246,8 +1246,8 @@
   },
   {
     "pname": "z440.atl.core",
-    "version": "6.8.0",
-    "hash": "sha256-eeiNzwXqDvw1xWOzubeKDth89MiU4q8qPesXWkvlPhc="
+    "version": "6.11.0",
+    "hash": "sha256-V1r1ftZ/Ud0pw/qwnqpJodRaGi9FyG3uIy3ykJUvxjg="
   },
   {
     "pname": "zlib.net-mutliplatform",
diff --git a/pkgs/by-name/je/jellyfin/package.nix b/pkgs/by-name/je/jellyfin/package.nix
index a83ce8174b47..90e509d30bcd 100644
--- a/pkgs/by-name/je/jellyfin/package.nix
+++ b/pkgs/by-name/je/jellyfin/package.nix
@@ -13,13 +13,13 @@
 
 buildDotnetModule rec {
   pname = "jellyfin";
-  version = "10.10.3"; # ensure that jellyfin-web has matching version
+  version = "10.10.5"; # ensure that jellyfin-web has matching version
 
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin";
     rev = "v${version}";
-    hash = "sha256-kobe2hlcDzYHMMTaRtfC8L9f2W1eS2SNcYolWr+wsJQ=";
+    hash = "sha256-fXjQ8h//C0Ox5pyyFazpcuVLZibKAbnXcY6OHLI2bDQ=";
   };
 
   propagatedBuildInputs = [ sqlite ];
