From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tone: 0.2.3 -> 0.2.4
Date: Mon, 20 Jan 2025 16:23:48 +0000
Message-ID: <375339.patch.127664106762@nixpkgs.nixlore.dev>
In-Reply-To: <375339@nixpkgs.nixlore.dev>
References: <375339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375339/commits/12766410676230dd660592590632b8ccda68a33f
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4789876b3b0eac0b0c7b117292d3bdb3647cefda)
---
 pkgs/by-name/to/tone/deps.json   | 8 ++++----
 pkgs/by-name/to/tone/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/to/tone/deps.json b/pkgs/by-name/to/tone/deps.json
index af126d75bdd0..586dfac16f49 100644
--- a/pkgs/by-name/to/tone/deps.json
+++ b/pkgs/by-name/to/tone/deps.json
@@ -141,8 +141,8 @@
   },
   {
     "pname": "Sandreas.AudioMetadata",
-    "version": "0.2.5",
-    "hash": "sha256-4FrW1QV4okSEswTpgj/dhFurR/2AHyTgqDgMBjRproI="
+    "version": "0.2.7",
+    "hash": "sha256-GYD+nAURuU99/3JH/4QTthhzAVsau/qpcvih4eiJxtk="
   },
   {
     "pname": "Sandreas.Files",
@@ -241,7 +241,7 @@
   },
   {
     "pname": "z440.atl.core",
-    "version": "6.9.0",
-    "hash": "sha256-lme55hhVwZ9Y/wVmekA0gVIsw3RUoyYuL9gMEHXuWMU="
+    "version": "6.11.0",
+    "hash": "sha256-V1r1ftZ/Ud0pw/qwnqpJodRaGi9FyG3uIy3ykJUvxjg="
   }
 ]
diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
index 64b737ad6c0d..a85045ebb079 100644
--- a/pkgs/by-name/to/tone/package.nix
+++ b/pkgs/by-name/to/tone/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "tone";
-  version = "0.2.3";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "sandreas";
     repo = "tone";
     tag = "v${version}";
-    hash = "sha256-NBFAPEeUKZgyfNlvcOBS1IpktEnI+fOd9WLj0ByzpLY=";
+    hash = "sha256-DX54NSlqAZzVQObm9qjUsYatjxjHKGcSLHH1kVD4Row=";
   };
 
   projectFile = "tone/tone.csproj";
